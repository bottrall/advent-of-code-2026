# frozen_string_literal: true

D = Steep::Diagnostic

target :lib do
  signature 'sig/generated'

  check 'lib'

  configure_code_diagnostics(D::Ruby.all_error)
end
