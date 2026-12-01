class Puzzle
  def part1(input)
    input.tally.sort_by { |k,v| v }.reverse.first(3).flat_map{|p| Integer(p[0]) }.inject(:*)
  end

  def part2(input)
    input.tally.sort_by { |k,v| v }.first(3).flat_map{|p| Integer(p[0]) }.inject(:*)
  end
end
