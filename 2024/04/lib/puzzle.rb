class Puzzle

  def part1(input)
    rows = input.map(&:strip)
    max_cols = rows[0].size
    max_rows = rows.count


    data = rows.map{|row| row.split("") }

    words = data.flat_map.each_with_index do |row, y|
      row.flat_map.each_with_index do |col, x|
        [
          word_right(data, x, y, max_cols, "XMAS"),
          word_left(data, x, y, "XMAS"),
          word_up(data, x, y, "XMAS"),
          word_down(data, x, y, max_rows, "XMAS"),
          word_diagonal_up_right(data, x, y, max_rows, max_cols, "XMAS"),
          word_diagonal_up_left(data, x, y, max_rows, max_cols, "XMAS"),
          word_diagonal_down_right(data, x, y, max_rows, max_cols, "XMAS"),
          word_diagonal_down_left(data, x, y, max_rows, max_cols, "XMAS"),
        ]
      end
    end.compact

    words.count
  end

  def part2(input)
    rows = input.map(&:strip)
    max_cols = rows[0].size
    max_rows = rows.count

    data = rows.map{|row| row.split("") }

    words = data.flat_map.each_with_index do |row, y|
      row.flat_map.each_with_index do |col, x|
        ((word_diagonal_up_right(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_up_left(data, x + 2, y, max_rows, max_cols, "MAS")) ||

        (word_diagonal_up_left(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_up_right(data, x - 2, y, max_rows, max_cols, "MAS"))) ||

        ((word_diagonal_down_right(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_up_left(data, x, y + 3, max_rows, max_cols, "MAS")) ||

        (word_diagonal_up_left(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_down_right(data, x, y - 3, max_rows, max_cols, "MAS"))) ||

        ((word_diagonal_down_right(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_down_left(data, x - 2, y, max_rows, max_cols, "MAS")) ||

        (word_diagonal_down_left(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_down_right(data, x - 2, y, max_rows, max_cols, "MAS"))) ||


        ((word_diagonal_down_left(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_up_left(data, y + 3, y, max_rows, max_cols, "MAS")) ||

        (word_diagonal_up_left(data, x, y, max_rows, max_cols, "MAS") &&
          word_diagonal_down_left(data, x, y - 3, max_rows, max_cols, "MAS")))
      end
    end

    words.compact.count
  end

  private

  def word_right(input, x, y, max_cols, target)
    return nil if x >= max_cols - 3
    word = target.size.times.map {|i| input[y][x + i] }.join

    puts "found word_right #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_left(input, x, y, target)
    return nil if x < 3
    word = target.size.times.map {|i| input[y][x - i] }.join
    puts "found word_left #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_up(input, x, y, target)
    return nil if  y < 3
    word = target.size.times.map {|i| input[y - i][x] }.join
    puts "found word_up #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_down(input, x, y, max_rows, target)
    return nil if y > max_rows - 4
    word = target.size.times.map {|i| input[y + i][x] }.join
    puts "found word_down #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_diagonal_up_right(input, x, y, max_rows, max_cols, target)
    return nil if y < 3 || x > max_cols - 3
    word = target.size.times.map {|i| input[y - i][x + i] }.join
    puts "found word_diagonal_up_right #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_diagonal_up_left(input, x, y, max_rows, max_cols, target)
    return nil if y < 3 || x < 3
    word = target.size.times.map {|i| input[y - i][x - i] }.join
    puts "found word_diagonal_up_left #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_diagonal_down_right(input, x, y, max_rows, max_cols, target)
    return nil if x > max_cols - 4 || y > max_rows - 4
    word = target.size.times.map {|i| input[y + i][x + i] }.join
    puts "found word_diagonal_down_right #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end

  def word_diagonal_down_left(input, x, y, max_rows, max_cols, target)
    return nil if x < 3 || y > max_rows - 4
    word = target.size.times.map {|i| input[y + i][x - i] }.join
        puts "found word_diagonal_down_left #{x},#{y} -> #{word}" if word == target
    return word if word == target
  end
end
