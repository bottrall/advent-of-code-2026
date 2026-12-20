# frozen_string_literal: true

require 'rake/testtask'
require 'rubocop/rake_task'

desc 'Make inputs/, where bin/fetch writes the puzzle inputs'
task :setup do
  mkdir_p 'inputs', verbose: false
end

requested_tests = ENV.delete('TEST')&.split(',')
whole_suite = requested_tests.nil? && !ENV.key?('TESTOPTS')

Rake::TestTask.new(:test) do |t|
  t.libs << 'test' << 'lib'
  t.test_files = FileList[*(requested_tests || 'test/**/*_test.rb')]
  t.ruby_opts << '-rsupport/coverage' if whole_suite
  t.warning = false
end

RuboCop::RakeTask.new(:lint) do |t|
  t.options = ['--ignore-parent-exclusion', *ENV.fetch('RUBOCOP_OPTS', '').split]
end

desc 'Type-check lib/ with Steep'
task :typecheck do
  sh "steep check --no-daemon #{ENV.fetch('STEEP_OPTS', '')}".strip
end
