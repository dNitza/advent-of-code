class Puzzle

  def part1(input)
    input.map do |batteries|
      batteries.chars.combination(2).map{ |pair| pair.join.to_i }.max
    end.sum
  end

  def part2(input)
    input.map do |batteries|
      result = []
      remaining = 12
      start_idx = 0

      while remaining > 0
        window_end = batteries.chars.length - remaining

        max_val = nil
        max_idx = nil

        (start_idx..window_end).each do |i|
          digit = batteries.chars[i].to_i
          if max_val.nil? || digit > max_val
            max_val = digit
            max_idx = i
          end
        end

        result << batteries.chars[max_idx]
        remaining -= 1
        start_idx = max_idx + 1
      end

      result.join.to_i
    end.sum
  end
end
