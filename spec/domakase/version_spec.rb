# frozen_string_literal: true

require "domakase"

describe Domakase do
  describe "VERSION" do
    it "is defined" do
      expect { Domakase::VERSION }.not_to raise_error
    end

    it "is a string" do
      expect(Domakase::VERSION).to be_a(String)
    end

    it "is semantic version" do
      expect(Domakase::VERSION).to match(/^\d+\.\d+\.\d+$/)
    end
  end
end
