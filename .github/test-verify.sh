#!/usr/bin/env bash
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
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git init -q "$tmp/core"
mkdir "$tmp/core/bom"
git -C "$tmp/core" -c user.email=test@example.org -c user.name=test commit -qm core --allow-empty
sha=$(git -C "$tmp/core" rev-parse HEAD)
reject() {
    if bash .github/verify.sh "$tmp/core" "$tmp/repo" "$@" > "$tmp/log" 2>&1; then
        exit 1
    fi
}
reject
grep "expected $(cat .github/framework-revision)" "$tmp/log"
GITHUB_EVENT_NAME=pull_request reject "$sha"
grep 'Only compatibility' "$tmp/log"
export GITHUB_EVENT_NAME=schedule
echo '<project><version>wrong</version></project>' > "$tmp/core/bom/pom.xml"
reject "$sha"
grep 'found wrong' "$tmp/log"
sed -n 's/.*<version>\(.*\)<\/version>.*/<project><version>\1<\/version><\/project>/p' pom.xml | head -1 > "$tmp/core/bom/pom.xml"
printf '#!/bin/sh\necho "upstream failed"\nexit 1\n' > "$tmp/mvn"
chmod +x "$tmp/mvn"
PATH="$tmp:$PATH" reject "$sha"
grep 'upstream failed' "$tmp/log"
