# frozen_string_literal: true

require 'rubocop/rake_task'

desc 'Make inputs/, where bin/fetch writes the puzzle inputs'
task :setup do
  mkdir_p 'inputs', verbose: false
end

RuboCop::RakeTask.new(:lint) do |t|
  t.options = ['--ignore-parent-exclusion', *ENV.fetch('RUBOCOP_OPTS', '').split]
end

desc 'Type-check lib/ with Steep'
task :typecheck do
  sh "steep check --no-daemon #{ENV.fetch('STEEP_OPTS', '')}".strip
end
