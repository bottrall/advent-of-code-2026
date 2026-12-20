# frozen_string_literal: true

require 'test_helper'
require 'day03'

describe Day03 do
  let(:lattice) { "#.#.#\n.....\n#.#.#\n.....\n#.#.#\n" }

  describe '#part1' do
    it 'counts the grid-aligned squares' do
      assert_equal 5, Day03.new(lattice).part1
    end
  end

  describe '#part2' do
    it 'counts the squares at any angle' do
      assert_equal 6, Day03.new(lattice).part2
    end
  end
end

describe Day03::Grid do
  let(:grid) { Day03::Grid.new(".#\n#.\n") }

  describe '#size' do
    it 'counts the rows' do
      assert_equal 2, grid.size
    end
  end

  describe '#tree?' do
    it 'finds no tree above the grid' do
      refute grid.tree?(-1, 1)
    end

    it 'finds no tree left of the grid' do
      refute grid.tree?(1, -1)
    end

    it 'finds no tree on the ground' do
      refute grid.tree?(0, 0)
    end

    it 'finds a tree' do
      assert grid.tree?(0, 1)
    end
  end

  describe '#trees' do
    it 'lists the trees by row, then column' do
      assert_equal [[0, 1], [1, 0]], grid.trees
    end
  end
end

describe Day03::Part1 do
  def solve(map) = Day03::Part1.new(Day03::Grid.new(map)).solve

  describe '#solve' do
    it 'counts a square whose corners are the corners of the map' do
      assert_equal 1, solve("#...#\n.....\n.....\n.....\n#...#\n")
    end

    it 'counts only squares whose four corners are trees' do
      assert_equal 1, solve("#.###\n.##.#\n##.##\n.#.#.\n.##.#\n")
    end

    it 'counts squares inside other squares' do
      assert_equal 2, solve("#..#\n.##.\n.##.\n#..#\n")
    end

    it 'counts overlapping squares' do
      assert_equal 2, solve("#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#\n")
    end

    it 'counts every size of square in a forest' do
      assert_equal 30, solve("#####\n" * 5)
    end
  end
end

describe Day03::Part2 do
  def solve(map) = Day03::Part2.new(Day03::Grid.new(map)).solve

  describe '#solve' do
    it 'counts a tilted square' do
      assert_equal 1, solve(".#.\n#.#\n.#.\n")
    end

    it 'counts every size and angle of square in a forest' do
      assert_equal 50, solve("#####\n" * 5)
    end
  end
end
