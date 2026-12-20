# frozen_string_literal: true

require 'test_helper'
require 'day04'

describe Day04 do
  describe '#part1' do
    it 'needs one instruction when the barcode has at most one known colour' do
      assert_equal 1, Day04.new("??b?????\n").part1
    end

    it 'needs one instruction for a barcode with no known colours' do
      assert_equal 1, Day04.new('???').part1
    end

    it 'finds the shortest repeating instructions' do
      assert_equal 3, Day04.new('rgbrgbrgbr').part1
    end

    it 'fills an unreadable colour with any colour' do
      assert_equal 2, Day04.new('?rv').part1
    end

    it 'adds up the shortest instructions for every barcode' do
      assert_equal 16, Day04.new("rgbrgbrgbr\n?rv\no??v???y\n??bg?v??\n??b?????\n???\n").part1
    end
  end

  describe '#part2' do
    it 'needs one instruction for a single colour' do
      assert_equal 1, Day04.new('r').part2
    end

    it 'finds the shortest instructions that repeat across the barcodes joined end to end' do
      assert_equal 3, Day04.new("rgbrgb\nrgb\n").part2
    end

    it 'fills an unreadable colour with any colour' do
      assert_equal 3, Day04.new("r?b\nr\n").part2
    end
  end
end
