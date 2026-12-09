# frozen_string_literal: true

class Day06
  # @rbs @input: String

  # @rbs input: String
  # @rbs return: void
  def initialize(input)
    @input = input
  end

  # @rbs return: Integer
  def part1
    graph = build_graph

    starting_light, = graph.find { |_light, neighbours| neighbours.size == 2 }

    raise '☹️' if starting_light.nil?

    steps = graph.count { |_light, neighbours| neighbours.size <= 3 } / 8

    visited = Set.new #: Set[Integer]

    (1..steps).inject(starting_light) do |light, _|
      visited.add(light)
      edges = (graph.fetch(light) - visited).to_a

      visited.merge(edges)

      first_edge, second_edge = edges

      diagonal = (graph.fetch(first_edge) & graph.fetch(second_edge)) - visited

      diagonal.first || 0
    end
  end

  # @rbs return: Integer
  def part2
    raise NotImplementedError
  end

  private

  # @rbs return: Hash[Integer, Set[Integer]]
  def build_graph
    initial_graph = {} #: Hash[Integer, Set[Integer]]

    @input.split.each_with_object(initial_graph) do |line, graph|
      light_label, _, neighbour_labels = line.partition('-')
      light = light_label.to_i

      graph[light] ||= Set.new

      neighbour_labels.split(',').map(&:to_i).each do |neighbour|
        graph[neighbour] ||= Set.new
        graph[light].add(neighbour)
        graph[neighbour].add(light)
      end
    end
  end
end
