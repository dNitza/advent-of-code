class Puzzle

  def part1(input)
    sliced = input.slice_before("").to_a
    register = sliced[0]
    ingredients = sliced[1].reject{|x| x == ""}.map(&:to_i)

    ranges = register.map{|r| Range.new(*r.split("-").map(&:to_i)) }

    ingredients.select { |ing| ranges.any? { |r| r.include? ing } }.count
  end

  def part2(input)
    sliced = input.slice_before('').to_a
    register = sliced[0]
    ranges = register.map { |r| r.split('-').map!(&:to_i) }

    # Sort ranges by start, then merge overlapping/adjacent intervals
    ranges.sort_by! { |a, b| [a, b] }

    merged = []
    ranges.each do |start, stop|
      if merged.empty?
        merged << [start, stop]
      else
        last_start, last_stop = merged[-1]
        if start <= last_stop + 1
          merged[-1][1] = [last_stop, stop].max
        else
          merged << [start, stop]
        end
      end
    end

    merged.sum { |s, e| e - s + 1 }
  end
end
