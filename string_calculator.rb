# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, numbers_part = parse_delimiter(numbers)
    number_array = parse_numbers(numbers_part, delimiter)

    validate_negatives(number_array)

    number_array.sum
  end

  private

  def parse_delimiter(numbers)
    if numbers.start_with?('//')
      delimiter_line, numbers_part = numbers.split("\n", 2)
      delimiter = delimiter_line[2..]
      [delimiter, numbers_part]
    else
      [',', numbers]
    end
  end

  def parse_numbers(numbers, delimiter)
    numbers.gsub("\n", delimiter).split(delimiter).map(&:to_i)
  end

  def validate_negatives(numbers)
    negatives = numbers.select(&:negative?)

    return if negatives.empty?

    raise ArgumentError, "negative numbers not allowed #{negatives.join(', ')}"
  end
end
