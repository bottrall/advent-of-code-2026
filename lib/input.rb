# frozen_string_literal: true

class Input
  # @rbs @day: Integer

  DIRECTORY = File.join(File.dirname(__FILE__, 2), 'inputs') #: String

  # @rbs day: Integer
  # @rbs return: void
  def initialize(day)
    @day = day
  end

  # @rbs return: String
  def path = File.join(DIRECTORY, format('day%02d.txt', @day))

  # @rbs return: String
  def read = File.read(path)
end
