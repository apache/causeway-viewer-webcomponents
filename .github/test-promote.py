#
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#       https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import promote as p


class Promotion(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.addCleanup(os.chdir, os.getcwd())
        os.chdir(tmp.name)
        self.real = p.run
        self.real("git", "init", "-q", "-b", "main")
        self.real("git", "init", "-q", "--bare", "remote")
        self.real("git", "remote", "add", "origin", "remote")
        Path(".github").mkdir()
        Path(p.FILE).write_text("1" * 40 + "\n")
        self.real("git", "add", p.FILE)
        self.commit()
        self.commands = []
        self.pulls = []
        self.allowed = True
        self.strict = True
        mock = patch.object(p, "run", self.run_command)
        mock.start()
        self.addCleanup(mock.stop)

    def commit(self):
        self.real("git", "-c", "user.name=test", "-c", "user.email=test@example.org",
                  "commit", "-qm", "base")
        self.base = self.real("git", "rev-parse", "HEAD")
        self.main = self.base

    def run_command(self, *args):
        if args[0] == "git":
            return self.real(*args)
        self.commands.append(args)
        if args[1] == "pr":
            return "42"
        path = args[2]
        if "compare/" in path:
            old, new = path.split("/")[-1].split("...")
            return "ahead" if new > old else "behind"
        if path.endswith("/git/ref/heads/main"):
            return p.json.dumps({"object": {"sha": self.main}})
        if "pulls?" in path:
            return p.json.dumps(self.pulls)
        if path.endswith("/rules/branches/main"):
            return p.json.dumps([{"type": "required_status_checks", "parameters": {
                "strict_required_status_checks_policy": self.strict,
                "required_status_checks": [{"context": "verify"}]}}])
        if path == "repos/" + p.REPO:
            return p.json.dumps({"allow_auto_merge": self.allowed})
        if path == "-X" and args[3] == "PATCH":
            return ""
        self.fail(args)

    def update(self, digit):
        p.promote(self.base, digit * 40, "https://example.org/build")

    def count(self, command):
        return sum(a[1:3] == ("pr", command) for a in self.commands)

    def test_refresh_and_reruns(self):
        self.update("3")
        tip = self.real("git", "rev-parse", "origin/" + p.BRANCH)
        self.pulls = [{"user": {"login": "github-actions[bot]"}, "number": 42,
                       "head": {"repo": {"full_name": p.REPO}, "sha": tip}}]
        self.update("2")
        self.update("3")
        self.assertEqual(self.count("merge"), 1)
        self.update("4")
        self.assertEqual(self.count("create"), 1)
        self.assertEqual(self.count("merge"), 2)
        self.assertEqual(self.real("git", "show", f"origin/{p.BRANCH}:{p.FILE}"), "4"*40)
        self.assertEqual(self.real("git", "diff", "--name-only", "HEAD", "origin/"+p.BRANCH), p.FILE)
        self.commit()
        self.update("4")
        self.assertEqual(self.count("merge"), 2)

    def test_retained_branch_after_merge(self):
        self.update("2")
        self.real("git", "restore", "--source=HEAD", "--staged", "--worktree", p.FILE)
        self.real("git", "-c", "user.name=test", "-c", "user.email=test@example.org",
                  "merge", "--no-ff", "-m", "merge proposal", "origin/" + p.BRANCH)
        self.main = self.base = self.real("git", "rev-parse", "HEAD")
        self.update("3")
        self.assertEqual(self.count("create"), 2)
        self.assertEqual(self.real("git", "diff", "--name-only", "HEAD", "origin/"+p.BRANCH), p.FILE)

    def test_concurrent_writer(self):
        # Move the remote branch after inspection but before the non-forced push.
        def race(*args):
            if args[:2] == ("git", "push"):
                self.real("git", "push", "origin", "HEAD:refs/heads/" + p.BRANCH)
                other = self.real("git", "-c", "user.name=test", "-c", "user.email=test@example.org",
                                  "commit-tree", "HEAD^{tree}", "-p", "HEAD", "-m", "other")
                self.real("git", "push", "origin", other + ":refs/heads/" + p.BRANCH)
            return self.run_command(*args)

        with patch.object(p, "run", race), self.assertRaises(p.subprocess.CalledProcessError):
            self.update("2")
        self.assertEqual(self.count("create"), 0)

    def test_base_race(self):
        self.main = "9" * 40
        self.update("2")
        self.assertEqual(self.count("create"), 0)

    def test_blocked(self):
        self.allowed = False
        self.update("2")
        self.assertEqual(self.count("merge"), 0)

    def test_no_strict_check(self):
        self.strict = False
        self.update("2")
        self.assertEqual(self.count("merge"), 0)


unittest.main()
