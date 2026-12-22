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
# Run in a clean, disposable PR checkout.
set -euo pipefail
cd "$(dirname "$0")/.."
base=${1:?Expected PR base SHA}
for dir in foundation/* vue sample-vue-petclinic/frontend; do
    [[ -f "$dir/package.json" ]] || continue
    inputs=("$dir/package.json" "$dir/package-lock.json")
    if [[ "$dir" == sample-vue-petclinic/frontend ]]; then
        inputs+=(vue/package.json vue/package-lock.json)
    fi
    if git diff --quiet "$base"...HEAD -- "${inputs[@]}"; then
        continue
    elif [[ $? != 1 ]]; then
        exit 1
    fi
    echo "Checking $dir"
    (
        cd "$dir"
        npm ci --ignore-scripts --no-audit --no-fund
        if [[ -x node_modules/.bin/playwright ]]; then
            node_modules/.bin/playwright install chromium --only-shell
        fi
        case "$dir" in
            vue) npm run verify ;;
            foundation/*) npm run build && npm run verify ;;
            sample-vue-petclinic/frontend) npm test -- --passWithNoTests && npm run build ;;
        esac
    )
done
git diff --exit-code --stat
untracked=$(git ls-files --others --exclude-standard)
if [[ -n "$untracked" ]]; then
    echo "Untracked generated files: $untracked" >&2
    exit 1
fi
