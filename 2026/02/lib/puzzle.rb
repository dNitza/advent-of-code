class Puzzle
  def part1(input)
    program = input.first.split("")
    waypoints = %w[r o y g b v]
    count_distance(program, waypoints, "r")
  end

  def part2(input)
    program = input.first.split("")
    waypoints = %w[r o y g b v]
    long_program = program.sort_by { |insn| waypoints.index(insn).zero? ? 6 : waypoints.index(insn) }.reverse
    count_distance(long_program, waypoints, "r")
  end

  private

  def count_distance(program, waypoints, starting_waypoint)
    prev_waypoint = starting_waypoint

    program.map do |nxt|
      res = waypoints.rotate(waypoints.index(prev_waypoint)).index(nxt)
      prev_waypoint = nxt
      res.zero? ? 6 : res
    end.inject(:+)
  end
end
