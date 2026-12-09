# frozen_string_literal: true

class Day05
  # @rbs @keypad: Keypad

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @keypad = Keypad.new(input)
  end

  # @rbs return: Integer
  def part1 = Part1.new(@keypad).solve

  # @rbs return: Integer
  def part2 = Part2.new(@keypad).solve

  class Keypad
    attr_reader :buttons #: Array[String]

    # @rbs input: String
    # @rbs return: void
    def initialize(input)
      @buttons = input.split.map { it.delete('[]') }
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

  class Part1
    # @rbs @keypad: Keypad

    # @rbs keypad: Keypad
    # @rbs return: void
    def initialize(keypad)
      @keypad = keypad
    end

    # @rbs return: Integer
    def solve
      calculate_all_permutations(@keypad.buttons).uniq.sum
    end

    private

    # @rbs buttons: Array[String]
    # @rbs return: Array[Integer]
    def calculate_all_permutations(buttons)
      (0..3).flat_map do |button_count|
        buttons
          .repeated_permutation(button_count)
          .map { it.inject(0) { |result, button| @keypad.calculate(result, button) } }
      end
    end
  end

  class Part2
    # @rbs @keypad: Keypad

    # @rbs keypad: Keypad
    # @rbs return: void
    def initialize(keypad)
      @keypad = keypad
    end

    # @rbs return: Integer
    def solve
      queue = [0]
      visited = Set.new([0])

      while queue.any?
        next_value = queue.pop

        raise '☹️' if next_value.nil?

        @keypad.buttons
               .map { @keypad.calculate(next_value, it) }
               .filter { it < 10_000 }
               .each { |value| queue.append(value) if visited.add?(value) }
      end

      visited.to_a.uniq.sum
    end
  end
end
