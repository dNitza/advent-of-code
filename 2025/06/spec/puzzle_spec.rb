require_relative "../lib/puzzle"

RSpec.describe Puzzle do

  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
 123 328  51 64
  45 64  387 23
  6 98  215 314
*   +   *   +
    INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 4277556
  end

  it "part 2" do
    input = <<-INPUT
123 328  51 64 
 45 64  387 23 
  6 98  215 314
*   +   *   +
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq 3263827
  end
end
