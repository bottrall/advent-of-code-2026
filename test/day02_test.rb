# frozen_string_literal: true

require 'test_helper'
require 'day02'

describe Day02 do
  describe '#part1' do
    it 'adds the steps to each next waypoint of the colour, starting at red' do
      assert_equal 16, Day02.new("obbvb\n").part1
    end

    it 'takes one step per colour when the program follows the pattern' do
      assert_equal 11, Day02.new('roygbv').part1
    end

    it 'goes all the way round for each colour that comes before the last' do
      assert_equal 30, Day02.new('vbgyor').part1
    end

    it 'goes a whole lap for a repeated colour' do
      assert_equal 35, Day02.new('vvvvvv').part1
    end
  end

  describe '#part2' do
    it 'visits the colours, the starting red included, from last in the pattern to first' do
      assert_equal 5 + 6 + 6 + 3 + 5, Day02.new('obbvb').part2
    end
  end
end
