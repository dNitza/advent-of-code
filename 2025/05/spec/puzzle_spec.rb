require_relative "../lib/puzzle"

RSpec.describe Puzzle do

  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
3-5
10-14
16-20
12-18

1
5
8
11
17
32
    INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 3
  end

  it "part 2" do
    input = <<-INPUT
3-5
10-14
16-20
12-18

1
5
8
11
17
32
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq 14
  end
end
