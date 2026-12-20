# frozen_string_literal: true

require 'test_helper'
require 'tmpdir'
require 'input'

describe Input do
  describe '#path' do
    it 'names the day with two digits' do
      assert_equal 'inputs/day07.txt', Input.new(7, directory: 'inputs').path
    end
  end

  describe '#read' do
    it 'reads the day’s input' do
      Dir.mktmpdir do |directory|
        File.write(File.join(directory, 'day12.txt'), "1-2\n")

        assert_equal "1-2\n", Input.new(12, directory:).read
      end
    end
  end
end
