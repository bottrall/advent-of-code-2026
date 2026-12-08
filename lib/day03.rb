# frozen_string_literal: true

class Day03
  # @rbs @grid: Grid

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @grid = Grid.new(input)
  end

  # @rbs return: Integer
  def part1 = Part1.new(@grid).solve

  # @rbs return: Integer
  def part2 = Part2.new(@grid).solve

  class Grid
    # @rbs @rows: Array[Array[String]]

    TREE = '#'

    # @rbs input: String
    # @rbs return: void
    def initialize(input)
      @rows = input.split.map(&:chars)
    end

    # @rbs return: Integer
    def size = @rows.size

    # @rbs row: Integer
    # @rbs col: Integer
    # @rbs return: bool
    def tree?(row, col) = row >= 0 && col >= 0 && @rows.dig(row, col) == TREE

    # @rbs return: Array[[Integer, Integer]]
    def trees
      (0...size).flat_map do |row|
        (0...size).filter_map { |col| [row, col] if tree?(row, col) }
      end
    end
  end

  class Part1
    # @rbs @grid: Grid

    # @rbs grid: Grid
    # @rbs return: void
    def initialize(grid)
      @grid = grid
    end

    # @rbs return: Integer
    def solve
      @grid.trees.sum { |row, col| (1...@grid.size).count { |size| square?(row, col, size) } }
    end

    private

    # @rbs row: Integer
    # @rbs col: Integer
    # @rbs size: Integer
    # @rbs return: bool
    def square?(row, col, size)
      @grid.tree?(row, col) &&
        @grid.tree?(row + size, col) &&
        @grid.tree?(row, col + size) &&
        @grid.tree?(row + size, col + size)
    end
  end

  class Part2
    # @rbs @grid: Grid

    # @rbs grid: Grid
    # @rbs return: void
    def initialize(grid)
      @grid = grid
    end

    # @rbs return: Integer
    def solve
      @grid.trees.combination(2).sum { |pair| squares_beside(pair) } / 4
    end

    private

    # @rbs pair: Array[[Integer, Integer]]
    # @rbs return: Integer
    def squares_beside(pair)
      row1, col1 = pair.fetch(0)
      row2, col2 = pair.fetch(1)
      row_step = row2 - row1
      col_step = col2 - col1

      [1, -1].count do |turn|
        @grid.tree?(row1 + (turn * col_step), col1 - (turn * row_step)) &&
          @grid.tree?(row2 + (turn * col_step), col2 - (turn * row_step))
      end
    end
  end
end
