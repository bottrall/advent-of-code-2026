# frozen_string_literal: true

D = Steep::Diagnostic

target :lib do
  check 'lib', inline: true

  configure_code_diagnostics(D::Ruby.all_error)
end
