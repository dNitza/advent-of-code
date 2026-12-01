require_relative "../lib/puzzle"

RSpec.describe Puzzle do
  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
    INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 186276
  end

  it "part 2" do
    input = <<-INPUT
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq 193050
  end
end
