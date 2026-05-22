# frozen_string_literal: true

require "domakase/controller"

describe Domakase::Controller do
  it "inherits from ActionController::Base" do
    expect(described_class.ancestors).to include(ActionController::Base)
  end
end
