# frozen_string_literal: true

class Input
  # @rbs @day: Integer
  # @rbs @directory: String

  DIRECTORY = File.join(File.dirname(__FILE__, 2), 'inputs') #: String

  # @rbs day: Integer
  # @rbs directory: String
  # @rbs return: void
  def initialize(day, directory: DIRECTORY)
    @day = day
    @directory = directory
  end

  # @rbs return: String
  def path = File.join(@directory, format('day%02d.txt', @day))

  # @rbs return: String
  def read = File.read(path)
end
