# frozen_string_literal: true

require "domakase/record"

describe Domakase::Record do
  it "is an abstract class" do
    expect(described_class.abstract_class?).to be true
  end

  it "inherits from ActiveRecord::Base" do
    expect(described_class.ancestors).to include(ActiveRecord::Base)
  end
end
