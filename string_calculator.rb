# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, numbers_string = parse_delimiter_and_numbers(numbers)
    number_array = parse_numbers(numbers_string, delimiter)

    number_array.sum
  end

  private

  def parse_delimiter_and_numbers(input)
    if input.start_with?('//')
      parts = input.split("\n", 2)
      delimiter = parts[0][2..]
      numbers_string = parts[1] || ''
      [delimiter, numbers_string]
    else
      [',', input]
    end
  end

  def parse_numbers(numbers_string, delimiter)
    numbers_string.gsub("\n", delimiter).split(delimiter).map(&:to_i)
  end
end
