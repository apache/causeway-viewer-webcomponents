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
mode=baseline
expected=$(cat .github/framework-revision)
if [[ $# == 3 && "${GITHUB_EVENT_NAME:-}" != pull_request* ]]; then
    mode=compatibility
    expected=$3
elif [[ $# != 2 ]]; then
    echo "Only compatibility builds can supply a core revision" >&2
    exit 1
fi
actual=$(git -C "$CAUSEWAY_ROOT" rev-parse HEAD)
echo "Viewer $(git rev-parse HEAD), Causeway $actual ($mode, expected $expected)"
[[ "$expected" =~ ^[0-9a-f]{40}$ && "$actual" == "$expected" ]]
[[ ! -e "$CAUSEWAY_ROOT/.build/viewer-webcomponents" && "$repo" == /* ]]
version=$(python3 - "$CAUSEWAY_ROOT" <<'PY'
import sys
import xml.etree.ElementTree as ET
requested = ET.parse("pom.xml").findtext("{*}parent/{*}version")
actual = ET.parse(sys.argv[1] + "/bom/pom.xml").findtext("{*}version")
if not requested or requested != actual:
    sys.exit(f"Expected Causeway {requested}, found {actual}")
print(actual)
PY
)
echo "Framework version $version"
options=(-B -ntp -nsu "-Dmaven.repo.local=$repo")
mvn "${options[@]}" -f "$CAUSEWAY_ROOT/supplemental-model/pom.xml" install
mvn "${options[@]}" -f "$CAUSEWAY_ROOT/pom.xml" -DskipTests install
check_origin() {
    local artifact
    for artifact in parent bom; do
        cmp "$CAUSEWAY_ROOT/$artifact/pom.xml" \
            "$repo/org/apache/causeway/causeway-$artifact/$version/causeway-$artifact-$version.pom"
    done
    if find "$repo/org/apache/causeway" -path '*-SNAPSHOT/*' -name 'maven-metadata-*.xml' ! -name maven-metadata-local.xml | grep .; then
        echo "Unexpected remote Causeway snapshot metadata" >&2
        exit 1
    fi
}
check_origin
mvn "${options[@]}" validate
mvn "${options[@]}" clean verify
check_origin
