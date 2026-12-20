# frozen_string_literal: true

require 'test_helper'
require 'day05'

describe Day05 do
  let(:buttons) { "[9] [*9] [/2] [1->9] [oct] [bksp]\n" }

  describe '#part1' do
    it 'adds up every number three presses reach' do
      assert_equal 4268, Day05.new(buttons).part1
    end
  end

  describe '#part2' do
    it 'adds up every number below 10000 any presses reach' do
      assert_equal 1 + 11 + 111 + 1111, Day05.new('[1] [bksp]').part2
    end
  end
end

describe Day05::Keypad do
  let(:keypad) { Day05::Keypad.new("[9] [*9] [/2] [1->9] [oct] [bksp]\n") }

  describe '#buttons' do
    it 'reads the buttons without their brackets' do
      assert_equal %w[9 *9 /2 1->9 oct bksp], keypad.buttons
    end
  end

  describe '#calculate' do
    it 'removes the last digit on bksp' do
      assert_equal 12, keypad.calculate(123, 'bksp')
    end

    it 'shows the number in octal on oct' do
      assert_equal 14, keypad.calculate(12, 'oct')
    end

    it 'replaces every digit on a swap' do
      assert_equal 929, keypad.calculate(121, '1->9')
    end

    it 'divides, rounding down' do
      assert_equal 6, keypad.calculate(13, '/2')
    end

    it 'multiplies' do
      assert_equal 108, keypad.calculate(12, '*9')
    end

    it 'appends a digit' do
      assert_equal 129, keypad.calculate(12, '9')
    end

    it 'replaces a zero with the digit' do
      assert_equal 9, keypad.calculate(0, '9')
    end
  end
end

describe Day05::Part1 do
  describe '#solve' do
    it 'counts a number several press sequences reach once' do
      assert_equal 0 + 1 + 11 + 111, Day05::Part1.new(Day05::Keypad.new('[1] [bksp]')).solve
    end
  end
end

describe Day05::Part2 do
  describe '#solve' do
    it 'stops at numbers of five digits' do
      assert_equal 2 + 22 + 222 + 2222, Day05::Part2.new(Day05::Keypad.new('[2]')).solve
    end
  end
end
