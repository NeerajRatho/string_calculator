require 'rspec'
require_relative 'string_calculator'

RSpec.describe StringCalculator do
  let(:calculator) { StringCalculator.new }

  it "returns 0 for empty string" do
    expect(calculator.add("")).to eq(0)
  end

  it "returns number" do
    expect(calculator.add("1")).to eq(1)
  end

  it "returns sum of two numbers" do
    expect(calculator.add("1,2")).to eq(3)
  end

  it "returns sum of numbers" do
    expect(calculator.add("1,2,3,4")).to eq(10)
  end

  it "handles newlines" do
    expect(calculator.add("1\n2,3")).to eq(6)
  end

  it "handles single custom delimiter" do
    expect(calculator.add("//;\n1;2")).to eq(3)
  end

  it "handles multi custom delimiter" do
    expect(calculator.add("//[***]\n1***2***3")).to eq(6)
  end

  it "handles custom delimiters" do
    expect(calculator.add("//[*][%]\n1*2%3")).to eq(6)
  end

  it "handles multiple delimiters" do
    expect(calculator.add("//[***][%%]\n1***2%%3")).to eq(6)
  end

  it "ignores numbers greater than 1000" do
    expect(calculator.add("2,1001")).to eq(2)
  end

  it "rais error for negative numbers" do
    expect { calculator.add("1,-2,-3") }.to raise_error("negatives not allowed -2,-3")
  end
end
