require_relative "../lib/puzzle"

RSpec.describe Puzzle do

  subject { described_class.new }

  it "part 1" do
    input = <<-INPUT
11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124
    INPUT

    expect(subject.part1(input.split("\n").map(&:chomp))).to eq 1227775554
  end

  it "part 2" do
    input = <<-INPUT
11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124
    INPUT

    expect(subject.part2(input.split("\n").map(&:chomp))).to eq 4174379265
  end
end
