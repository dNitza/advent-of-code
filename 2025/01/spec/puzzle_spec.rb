require_relative "../lib/puzzle"

RSpec.describe Puzzle do
  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
      L68
      L30
      R48
      L5
      R60
      L55
      L1
      L99
      R14
      L82
    INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 3
  end

  it "part 2" do
    input = <<-INPUT
      L68
      L30
      R48
      L5
      R60
      L55
      L1
      L99
      R14
      L82
      R1245
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq 15
  end
end
