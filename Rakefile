# frozen_string_literal: true

require 'rubocop/rake_task'

RuboCop::RakeTask.new(:lint) do |t|
  t.options = ['--ignore-parent-exclusion', *ENV.fetch('RUBOCOP_OPTS', '').split]
end

desc 'Type-check lib/ with Steep'
task :typecheck do
  sh "steep check --no-daemon #{ENV.fetch('STEEP_OPTS', '')}".strip
end

desc 'Run everything CI runs'
task ci: %i[lint typecheck]

task default: :ci
