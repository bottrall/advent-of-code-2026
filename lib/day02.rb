# frozen_string_literal: true

class Day02
  # @rbs @input: String

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @input = input
  end

  SEQUENCE = %w[r o y g b v].freeze #: Array[String]
  POSITIONS = SEQUENCE.each_with_index.to_h #: Hash[String, Integer]

  # @rbs return: Integer
  def part1
    ['r', *@input.strip.chars].each_cons(2).sum do |from, to|
      ((POSITIONS.fetch(to) - POSITIONS.fetch(from) - 1) % SEQUENCE.size) + 1
    end
  end

  # @rbs return: Integer
  def part2
    raise NotImplementedError
  end
end
