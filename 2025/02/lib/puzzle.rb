class Puzzle

  def part1(input)
    id_pairs = input.first.split(",")
    id_pairs.map do |id_pair|
      start, stop = id_pair.split("-").map(&:to_i)
      range = *(start..stop)
      range.filter { |num| num > 10 && num.to_s.chars.each_slice(num.to_s.size / 2).to_a.uniq.count == 1 && num.to_s.size.even? }
    end.flatten.sum
  end

  def part2(input)
    id_pairs = input.first.split(",")
    id_pairs.map do |id_pair|
      start, stop = id_pair.split("-").map(&:to_i)
      range = *(start..stop)
      ids = range.filter do |num|
        repeated_n_times?(num: num)\
      end

      ids
    end.flatten.sum
  end

  def repeated_n_times?(num:)
    return false if num < 10

    str = num.to_s
    (1..str.length / 2).each do |len|
      next unless (str.length % len).zero?

      sub = str[0...len]
      return true if str == sub * (str.length / len)
    end

    false
  end
end
