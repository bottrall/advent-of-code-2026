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
    program
      .each_cons(2)
      .sum { distance(it) }
  end

  # @rbs return: Integer
  def part2
    program
      .sort_by { -POSITIONS.fetch(it) }
      .each_cons(2)
      .sum { distance(it) }
  end

  private

  # @rbs return: Array[String]
  def program
    ['r', *@input.strip.chars]
  end

  # @rbs pair: Array[String]
  # @rbs return: Integer
  def distance(pair)
    ((POSITIONS.fetch(pair.at(1)) - POSITIONS.fetch(pair.at(0)) - 1) % SEQUENCE.size) + 1
  end
end
