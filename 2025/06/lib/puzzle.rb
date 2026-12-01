class Puzzle

  def part1(input)
    math = input.map{ it.split(" ") }
    nums = math[0...-1].rotate
    ops = math[-1]

    results = []

    ops.map.each_with_index do |op, idx|
      case op
      when "+"
        results << nums.map{|n| n[idx].to_i }.sum
      when "*"
        results << nums.map{|n| n[idx].to_i }.inject(:*)
      end
    end

    results.sum
  end

  def part2(input)
    math = input
    ops = math[-1].split(" ").reverse
    nums = math[0...-1].map {|n| n.chars }
      .map{|x| x.map {|xx| xx.gsub(/[[:space:]]/, "") } }
      .transpose
      .slice_when{|x| x.join == "" }
      .to_a
      .reverse

    results = []

    vals = nums.map{|x| x.map{|n| n.join.to_i }.reject { |n| n.zero? } }

    ops.map.each_with_index do |op, idx|
      next_vals = vals[idx]

      case op
      when "+"
        results << next_vals.sum
      when "*"
        results << next_vals.inject(:*)
      end
    end

    results.sum
  end
end
