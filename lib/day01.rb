# frozen_string_literal: true

class Day01
  # @rbs @input: String

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @input = input
  end

  # @rbs return: Integer
  def part1
    @input
      .split
      .map(&:to_i)
      .tally
      .max_by(3, &:last)
      .map(&:first)
      .inject { |product, value| product * value }
  end

  # @rbs return: Integer
  def part2
    @input
      .split
      .map(&:to_i)
      .tally
      .min_by(3, &:last)
      .map(&:first)
      .inject { |product, value| product * value }
  end
end
