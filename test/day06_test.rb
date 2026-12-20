# frozen_string_literal: true

require 'test_helper'
require 'day06'

describe Day06 do
  describe '#part1' do
    it 'refuses lights with no corner' do
      assert_raises_with_message(RuntimeError, '☹️') { Day06.new("1-2\n").part1 }
    end

    it 'finds the light at the centre of the grid' do
      assert_equal 6, Day06.new("7-8\n6-9,8\n1-4,6\n5-7,6,2\n9-2,4\n3-1\n8-3\n").part1
    end

    it 'walks the diagonal to the centre of a larger grid' do
      lights = (1..25).map do |light|
        right = (light + 1 if light % 5 != 0)
        down = (light + 5 if light <= 20)
        "#{light}-#{[right, down].compact.join(',')}"
      end

      assert_equal 13, Day06.new(lights.join("\n")).part1
    end
  end
end
