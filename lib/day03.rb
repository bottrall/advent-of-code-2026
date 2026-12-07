# frozen_string_literal: true

class Day03
  # @rbs @input: String
  # @rbs @grid: Array[Array[String]]

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @input = input
  end

  TREE = '#'

  # @rbs return: Integer
  def part1
    grid.each_index.sum { |row| process_row(row) }
  end

  # @rbs return: Integer
  def part2
    raise NotImplementedError
  end

  private

  # @rbs return: Array[Array[String]]
  def grid
    @grid ||= @input.split.map(&:chars)
  end

  # @rbs row: Integer
  # @rbs return: Integer
  def process_row(row)
    grid.each_index.sum do |col|
      next 0 unless tree?(row, col)

      (1...grid.size).count { |size| square?(row, col, size) }
    end
  end

  # @rbs row: Integer
  # @rbs col: Integer
  # @rbs size: Integer
  # @rbs return: bool
  def square?(row, col, size)
    tree?(row, col) && tree?(row + size, col) && tree?(row, col + size) && tree?(row + size, col + size)
  end

  # @rbs row: Integer
  # @rbs col: Integer
  # @rbs return: bool
  def tree?(row, col) = grid.dig(row, col) == TREE
end
