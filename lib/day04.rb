# frozen_string_literal: true

class Day04
  # @rbs @input: String

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @input = input
  end

  # @rbs return: Integer
  def part1
    @input.split.sum do |barcode|
      barcode_array = barcode.chars
      unique_colors = barcode_array.uniq.reject { it == '?' }

      next 1 if unique_colors.size <= 1

      (2..barcode.size).find do |instructions|
        unique_colors.repeated_permutation(instructions).any? do |combination|
          candidate = combination.cycle.first(barcode.size)
          barcode_array.zip(candidate).all? { |expected, actual| expected == '?' || expected == actual }
        end
      end
    end
  end

  # @rbs return: Integer
  def part2
    barcode = @input.split.join
    barcode_array = barcode.chars

    (2..barcode.size).find do |instructions|
      barcode_array
        .each_with_index
        .group_by { |_char, index| index % instructions }
        .values.map { |pairs| pairs.map(&:first) }.all? { |group| group.uniq.reject { it == '?' }.size <= 1 }
    end || barcode.size
  end
end
