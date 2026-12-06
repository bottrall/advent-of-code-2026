# frozen_string_literal: true

require 'fileutils'
require 'rubocop/rake_task'
require 'tmpdir'

RuboCop::RakeTask.new(:lint) do |t|
  t.options = ['--ignore-parent-exclusion', *ENV.fetch('RUBOCOP_OPTS', '').split]
end

def write_signatures(output)
  FileUtils.rm_rf(output)
  FileUtils.mkdir_p(output)
  sh 'rbs-inline', '--opt-out', "--output=#{output}", 'lib', verbose: false
end

desc 'Regenerate sig/generated from the inline annotations in lib/'
task :generate do
  write_signatures('sig/generated')
end

namespace :rbs do
  desc 'Fail if sig/generated is out of date with lib/'
  task :check do
    FileUtils.mkdir_p(%w[tmp sig/generated])
    Dir.mktmpdir('rbs-check', 'tmp') do |dir|
      write_signatures(dir)
      sh 'diff', '-ru', 'sig/generated', dir do |ok, _|
        abort 'sig/generated is out of date; run bin/generate' unless ok
      end
    end
  end
end

desc 'Type-check lib/ with Steep'
task :steep do
  sh "steep check --no-daemon #{ENV.fetch('STEEP_OPTS', '')}".strip
end

desc 'Check sig/generated is current, then type-check'
task typecheck: %w[rbs:check steep]

desc 'Run everything CI runs'
task ci: %i[lint typecheck]

task default: :ci
