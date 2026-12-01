class Puzzle

  def part1(input)
    position = 50
    num_zeros = 0
    input.each do |line|
      matches = line.match(/(L|R)(\d+)/)
      dir = matches[1]
      num = Integer(matches[2])
      clamped_num = num > 100 ? num % 100 : num

      case dir
      when "L"
        next_pos = position - clamped_num
        puts "Moving left #{clamped_num} — from #{position} to #{next_pos}"
      when "R"
        next_pos = position + clamped_num
        puts "Moving right #{clamped_num} — from #{position} to #{next_pos}"
      end

      if next_pos > 99
        position = next_pos - 100
      elsif next_pos < 0
        position = 100 + next_pos
      else
        position = next_pos
      end

      raise "Position out of bounds" if position > 99 || position < 0
      puts position

      num_zeros += 1 if position == 0
    end

    num_zeros
  end

  def part2(input)
    position = 50
    num_clicks = 0
    input.each do |line|
      matches = line.match(/(L|R)(\d+)/)
      dir = matches[1]
      num = Integer(matches[2])
      # num_clicks += num > 100 ? num / 100 : 0
      clamped_num = num  #> 100 ? num % 100 : num

      case dir
      when "L"
        # puts "Moving left #{clamped_num} times from #{position} to #{position - clamped_num}"
        clamped_num.times do |times|
          position -= 1

          puts "L Moved from #{position} to #{position - 1}"

          if times != clamped_num - 1 && position - 1 == 0
            num_clicks += 1
          end

          if position < 0
            position = 99
          end
        end
      when "R"
        # puts "Moving right #{clamped_num} times from #{position} to #{position + clamped_num}"
        clamped_num.times do |times|
          position += 1

          puts "R Moved from #{position} to #{position + 1}"

          if times != clamped_num - 1 && position + 1 == 99
            num_clicks += 1
          end

          if position > 99
            position = 0
          end
        end
      end

      raise "Position out of bounds" if position > 99 || position < 0
      # puts position
    end

    num_clicks
  end
end
