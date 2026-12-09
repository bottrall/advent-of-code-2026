# frozen_string_literal: true

class Day05
  # @rbs @input: String

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @input = input
  end

  # @rbs return: Integer
  def part1 = Part1.new(@input).solve

  # @rbs return: Integer
  def part2
    raise NotImplementedError
  end

  class Part1
    # @rbs @input: String

    # @rbs input: String
    # @rbs return: void
    def initialize(input)
      @input = input
    end

    # @rbs return: Integer
    def solve
      calculate_all_permutations(@input.split.map { it.delete('[]') }).uniq.sum
    end

    private

    # @rbs buttons: Array[String]
    # @rbs return: Array[Integer]
    def calculate_all_permutations(buttons)
      (0..3).flat_map do |button_count|
        buttons
          .repeated_permutation(button_count)
          .map { it.inject(0) { |result, button| calculate(result, button) } }
      end
    end

    # @rbs result: Integer
    # @rbs button: String
    # @rbs return: Integer
    def calculate(result, button)
      if button == 'bksp' then result / 10
      elsif button == 'oct' then result.to_s(8).to_i
      elsif button.include?('->')
        from, _, to = button.partition('->')
        result.to_s.gsub(from, to).to_i
      elsif button.start_with?('/') then result / button.delete('/').to_i
      elsif button.start_with?('*') then result * button.delete('*').to_i
      else (result * 10) + button.to_i
      end
    end
  end
end
