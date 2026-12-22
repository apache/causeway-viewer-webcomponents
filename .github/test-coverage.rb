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
require_relative 'coverage'
require 'minitest/autorun'

class CoverageTest < Minitest::Test
  def setup
    @config = YAML.safe_load(File.read('.github/dependabot.yml'))
    @files = live_files(`git ls-files -z`.split("\0"))
  end

  def test_archived_experiments_are_excluded_only_under_archive
    paths = %w[pom.xml package.json package-lock.json]
    archived = paths.map { |name| "openspec/changes/archive/example/evidence/#{name}" }
    active = paths.map { |name| "openspec/changes/archive-preview/#{name}" }
    assert_equal active, live_files(archived + active)
    assert_raises(RuntimeError) { coverage(@config, live_files(@files + active)) }
  end

  def test_missing_and_duplicate
    dirs = @config['updates'].find { |job| job['package-ecosystem'] == 'npm' }['directories']
    path = dirs.pop
    assert_includes assert_raises(RuntimeError) { coverage(@config, @files) }.message, path
    dirs.push(path, path)
    assert_includes assert_raises(RuntimeError) { coverage(@config, @files) }.message, path
  end

  def test_new_and_unpaired
    @files << 'new/package.json'
    assert_includes assert_raises(RuntimeError) { coverage(@config, @files) }.message, 'new/package-lock.json'
    @files << 'new/package-lock.json'
    assert_includes assert_raises(RuntimeError) { coverage(@config, @files) }.message, '/new'
  end
end
