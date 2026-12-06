# frozen_string_literal: true

module Input
  extend self

  DIRECTORY = File.join(File.dirname(__FILE__, 2), 'inputs') #: String

  # @rbs day: Integer
  # @rbs return: String
  def path(day) = File.join(DIRECTORY, format('day%02d.txt', day))

  # @rbs day: Integer
  # @rbs return: String
  def read(day) = File.read(path(day))
end
