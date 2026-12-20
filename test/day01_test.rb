# frozen_string_literal: true

require 'test_helper'
require 'day01'

describe Day01 do
  let(:ids) { %w[57 57 55 57 76 78 57 45 43 78 43 76 43 78 57 45 57 76 43 43 76].join("\n") }

  describe '#part1' do
    it 'multiplies the three most common IDs' do
      assert_equal 57 * 43 * 76, Day01.new(ids).part1
    end
  end

  describe '#part2' do
    it 'multiplies the three least common IDs' do
      assert_equal 55 * 45 * 78, Day01.new(ids).part2
    end
  end
end
