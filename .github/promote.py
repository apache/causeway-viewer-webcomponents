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
"""Run only in the trusted viewer main job, after compatibility succeeds."""
import json
import os
from pathlib import Path
import re
import subprocess
import sys

REPO = "apache/causeway-viewer-webcomponents"
BRANCH = "automation/framework-revision"
FILE = ".github/framework-revision"


def run(*args):
    return subprocess.check_output(args, text=True).strip()


def api(path):
    return json.loads(run("gh", "api", f"repos/{REPO}/{path}".rstrip("/")))


def sha(value):
    if not re.fullmatch("[0-9a-f]{40}", value):
        raise ValueError("Invalid commit SHA")
    return value


def newer(candidate, previous):
    if candidate == previous:
        return False
    status = run("gh", "api", f"repos/apache/causeway/compare/{previous}...{candidate}",
                 "--jq", ".status")
    if status not in ("ahead", "behind"):
        raise ValueError("Divergent core history requires maintainer review")
    return status == "ahead"


def required_verification():
    # Require strict checks so a changed base must be verified again.
    rules = api("rules/branches/main")
    for rule in rules:
        if rule["type"] != "required_status_checks":
            continue
        params = rule["parameters"]
        if params.get("strict_required_status_checks_policy") and any(
                check["context"] == "verify" for check in params["required_status_checks"]):
            return True
    return False


def promote(base, core, link):
    print(f"Verified viewer {base} with core {core}", flush=True)
    if api("git/ref/heads/main")["object"]["sha"] != base:
        return print("Viewer moved, wait for a current build")
    if not newer(core, sha(run("git", "show", f"{base}:{FILE}"))):
        return print("Already recorded or superseded")

    pulls = api(f"pulls?state=open&base=main&head=apache:{BRANCH}")
    if len(pulls) > 1:
        raise ValueError("Unexpected duplicate baseline PRs")
    pr = pulls[0] if pulls else None
    if pr and (pr["user"]["login"] != "github-actions[bot]" or
               pr["head"]["repo"]["full_name"] != REPO):
        raise ValueError("Unexpected baseline PR owner")

    remote = run("git", "ls-remote", "origin", f"refs/heads/{BRANCH}")
    parents = ["-p", base]
    if remote:
        tip = sha(remote.split()[0])
        # A retained, fully merged branch has no outstanding proposal.
        if not pr and run("git", "merge-base", base, tip) == tip:
            remote = ""
    if remote:
        if pr and pr["head"]["sha"] != tip:
            raise ValueError("PR branch changed during promotion")
        if run("git", "diff", "--name-only", f"{base}...{tip}") != FILE:
            raise ValueError("Unexpected baseline branch contents")
        pending = sha(run("git", "show", f"{tip}:{FILE}"))
        if pending != core and not newer(core, pending):
            return print("Newer candidate pending")
        if pending == core and pr and run("git", "rev-parse", tip + "^1") == base:
            return print("Already proposed")
        parents.extend(["-p", tip])
    elif pr:
        raise ValueError("PR branch disappeared")

    Path(FILE).write_text(core + "\n")
    run("git", "add", "--", FILE)
    tree = run("git", "write-tree")
    if run("git", "diff", "--name-only", base, tree) != FILE:
        raise ValueError("Expected only the framework revision")
    head = run("git", "-c", "user.name=github-actions[bot]", "-c",
               "user.email=41898282+github-actions[bot]@users.noreply.github.com",
               "commit-tree", tree, *parents, "-m", f"Updates Causeway baseline to {core[:12]}")
    if api("git/ref/heads/main")["object"]["sha"] != base:
        return print("Viewer moved before publication")
    run("git", "push", "origin", f"{head}:refs/heads/{BRANCH}")
    body = f"Verified viewer `{base}` against Causeway `{core}`.\n\n[Compatibility run]({link})"
    if pr:
        number = str(pr["number"])
        run("gh", "api", "-X", "PATCH", f"repos/{REPO}/pulls/{number}", "-f", f"body={body}")
    else:
        number = run("gh", "pr", "create", "--head", BRANCH, "--base", "main",
                     "--title", "Update verified Causeway snapshot", "--body", body)
    print("Check the PR for workflow approval requirements:", number)
    if not api("")["allow_auto_merge"] or not required_verification():
        return print("::warning::Leave PR pending. Ask ASF to enable auto-merge and strict required verify checks.")
    run("gh", "pr", "merge", number, "--auto", "--squash", "--match-head-commit", head)


if __name__ == "__main__":
    try:
        promote(sha(os.environ["GITHUB_SHA"]), sha(os.environ["CORE"]),
                f"https://github.com/{REPO}/actions/runs/{os.environ['GITHUB_RUN_ID']}")
    except (ValueError, KeyError, subprocess.CalledProcessError) as error:
        sys.exit(f"Promotion stopped. Check branch, PR permissions and required checks. {error}")
