require_relative "../lib/puzzle"

RSpec.describe Puzzle do
  
  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
.....
.S-7.
.|.|.
.L-J.
.....
    INPUT

    input2 = <<-INPUT
..F7.
.FJ|.
SJ.L7
|F--J
LJ...
  INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 4
    expect(subject.part1(input2.split("\n").map(&:chomp))).to eq 8
  end

  it "part 2" do
    input = <<-INPUT
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq true
  end
end
