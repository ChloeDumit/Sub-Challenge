# frozen_string_literal: true

RSpec.describe Challenge do
  it "has a version number" do
    expect(Challenge::VERSION).not_to be nil
  end

  it "is a module" do
    expect(Challenge).to be_a(Module)
  end
end
