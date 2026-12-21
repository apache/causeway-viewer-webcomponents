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
cd "$(dirname "$0")/.."
export CAUSEWAY_ROOT="${1:?Pass the absolute path to a fresh Causeway checkout}"
repo="${2:?Pass the absolute path to an isolated Maven repository}"
expected=$(cat .github/framework-revision)
actual=$(git -C "$CAUSEWAY_ROOT" rev-parse HEAD)
echo "Viewer $(git rev-parse HEAD)"
echo "Causeway $actual"
[[ "$actual" == "$expected" && ! -e "$CAUSEWAY_ROOT/.build/viewer-webcomponents" ]] || exit 1
options=(-B -ntp "-Dmaven.repo.local=$repo")
mvn "${options[@]}" -f "$CAUSEWAY_ROOT/supplemental-model/pom.xml" install
mvn "${options[@]}" -f "$CAUSEWAY_ROOT/pom.xml" -DskipTests install
mvn "${options[@]}" validate
mvn "${options[@]}" clean verify
