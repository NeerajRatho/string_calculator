class StringCalculator
  DEFAULT_DELIMITERS = [",", "\n"].freeze

  def add(numbers)
    return 0 if numbers.nil? || numbers.empty?

    delimiters, numbers_string = parse_numbers(numbers)
    nums = split_numbers(numbers_string, delimiters)

    check_negatives!(nums)

    nums.select { |n| n <= 1000 }.sum
  end

  private

  def parse_numbers(numbers)
    return [DEFAULT_DELIMITERS, numbers] unless numbers.start_with?("//")

    header, body = numbers.split("\n", 2)
    delimiters = get_delimiters(header[2..])
    [DEFAULT_DELIMITERS + delimiters, body]
  end

  def get_delimiters(header)
    if header.start_with?("[")
      header.scan(/\[([^\]]+)\]/).flatten 
    else
      [header]
    end
  end

  def split_numbers(numbers_string, delimiters)
    regex = Regexp.union(delimiters.map { |d| Regexp.new(Regexp.escape(d)) })
    numbers_string.split(regex).map(&:to_i)
  end

  def check_negatives!(nums)
    negatives = nums.select(&:negative?)
    raise "negatives not allowed #{negatives.join(',')}" unless negatives.empty?
  end
end
