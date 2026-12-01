require_relative "../lib/puzzle"

RSpec.describe Puzzle do

  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
987654321111111
811111111111119
234234234234278
818181911112111
    INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 357
  end

  it "part 2" do
    input = <<-INPUT
987654321111111
811111111111119
234234234234278
818181911112111
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq 3121910778619
  end
end
