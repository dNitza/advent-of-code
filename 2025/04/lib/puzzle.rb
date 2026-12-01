class Puzzle

  def part1(input)
    grid = input.map do |row|
      row.chars
    end

    grid.each_with_index.flat_map do |row, y|
      row.each_with_index.flat_map do |pos, x|

        next "." unless pos == "@"

        count = [
          x - 1 >= 0 ? grid.fetch(y, nil)&.fetch(x - 1, nil) : nil,
          x + 1 <= row.count ? grid.fetch(y, nil)&.fetch(x + 1, nil) : nil,
          y - 1 >= 0 ? grid.fetch(y - 1, nil)&.fetch(x, nil) : nil,
          y + 1 <= grid.count ? grid.fetch(y + 1, nil)&.fetch(x, nil) : nil,
          y - 1 >= 0 && x - 1 >= 0 ? grid.fetch(y - 1, nil)&.fetch(x - 1, nil) : nil,
          y - 1 >= 0 && x + 1 <= row.count ? grid.fetch(y - 1, nil)&.fetch(x + 1, nil) : nil,
          y + 1 <= grid.count && x - 1 >= 0 ? grid.fetch(y + 1, nil)&.fetch(x - 1, nil) : nil,
          y + 1 <= grid.count && x + 1 <= row.count ? grid.fetch(y + 1, nil)&.fetch(x + 1, nil) : nil
        ].count("@")

        next "x" if count < 4

        next "@"
      end
    end.count("x")
  end

  def part2(input)
    grid = input.map do |row|
      row.chars
    end

    remove_rolls(grid).flatten.count("x")
  end

  def remove_rolls(grid)
    rolls_removed = false
    grid.each_with_index.flat_map do |row, y|
      row.each_with_index.flat_map do |pos, x|
        next unless pos == "@"

        count = [
          x - 1 >= 0 ? grid.fetch(y, nil)&.fetch(x - 1, nil) : nil,
          x + 1 <= row.count ? grid.fetch(y, nil)&.fetch(x + 1, nil) : nil,
          y - 1 >= 0 ? grid.fetch(y - 1, nil)&.fetch(x, nil) : nil,
          y + 1 <= grid.count ? grid.fetch(y + 1, nil)&.fetch(x, nil) : nil,
          y - 1 >= 0 && x - 1 >= 0 ? grid.fetch(y - 1, nil)&.fetch(x - 1, nil) : nil,
          y - 1 >= 0 && x + 1 <= row.count ? grid.fetch(y - 1, nil)&.fetch(x + 1, nil) : nil,
          y + 1 <= grid.count && x - 1 >= 0 ? grid.fetch(y + 1, nil)&.fetch(x - 1, nil) : nil,
          y + 1 <= grid.count && x + 1 <= row.count ? grid.fetch(y + 1, nil)&.fetch(x + 1, nil) : nil
        ].count("@")

        if count < 4
          grid[y][x] = "x"
          rolls_removed = true
        end

      end
    end

    remove_rolls(grid) if rolls_removed

    grid
  end
end
