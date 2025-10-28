# frozen_string_literal: true

require 'rspec'
require_relative 'string_calculator'

RSpec.describe StringCalculator do
  describe '#add' do
    it 'returns 0 for empty string' do
      calculator = StringCalculator.new
      expect(calculator.add('')).to eq(0)
    end

    it 'returns the number for single number string' do
      calculator = StringCalculator.new
      expect(calculator.add('1')).to eq(1)
    end

    it 'returns sum of two numbers' do
      calculator = StringCalculator.new
      expect(calculator.add('1,5')).to eq(6)
    end

    it 'returns sum of multiple numbers' do
      calculator = StringCalculator.new
      expect(calculator.add('1,2,3,4,5')).to eq(15)
    end

    it 'handles newlines between numbers' do
      calculator = StringCalculator.new
      expect(calculator.add("1\n2,3")).to eq(6)
    end

    it 'supports custom delimiter' do
      calculator = StringCalculator.new
      expect(calculator.add("//;\n1;2")).to eq(3)
    end

    it 'throws exception for negative numbers' do
      calculator = StringCalculator.new
      expect { calculator.add('-1') }
        .to raise_error(ArgumentError, 'negative numbers not allowed -1')
    end

    it 'shows all negative numbers in exception' do
      calculator = StringCalculator.new
      expect { calculator.add('1,-2,3,-4') }
        .to raise_error(ArgumentError, 'negative numbers not allowed -2, -4')
    end
  end
end
