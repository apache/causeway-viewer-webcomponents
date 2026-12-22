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
require 'yaml'
require 'rexml/document'

# Historical reproduction harnesses are frozen evidence outside the build.
def live_files(files)
  files.reject { |path| path.start_with?('openspec/changes/archive/') }
end

def coverage(config, files)
  expected = [['maven', '/'], ['github-actions', '/']]
  files.grep(%r{(^|/)package(-lock)?\.json$}).map { |f| File.dirname(f) }.uniq.each do |dir|
    %w[package.json package-lock.json].each do |name|
      path = File.join(dir, name).delete_prefix('./')
      raise "Missing #{path}" unless files.include?(path)
    end
    expected << ['npm', dir == '.' ? '/' : "/#{dir}"]
  end
  actual = config.fetch('updates').flat_map do |job|
    raise "Expected weekly default branch job: #{job}" unless job.dig('schedule', 'interval') == 'weekly' && !job.key?('target-branch')
    (Array(job['directory']) + Array(job['directories'])).map { |path| [job['package-ecosystem'], path] }
  end
  (expected | actual).each do |pair|
    raise "Check coverage for #{pair.join(' ')}" unless expected.include?(pair) && actual.count(pair) == 1
  end
end

if __FILE__ == $0
  files = live_files(`git ls-files -z`.split("\0"))
  coverage(YAML.safe_load(File.read('.github/dependabot.yml')), files)
  modules = REXML::Document.new(File.read('pom.xml')).get_elements('project/modules/module')
  reactor = ['pom.xml'] + modules.map { |m| "#{m.text}/pom.xml" }
  poms = files.grep(%r{(^|/)pom\.xml$})
  raise "Check root Maven discovery: #{(poms - reactor) + (reactor - poms)}" unless poms.sort == reactor.sort
  puts poms, files.grep(%r{(^|/)package(-lock)?\.json$|^\.github/workflows/})
end
