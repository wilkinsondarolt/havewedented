# frozen_string_literal: true

require "rails_helper"

RSpec.describe CoatOfArms do
  it "always pairs a metal with a colour" do
    kinds = (1..200).map { |id| described_class.new(id).then { [ it.field.kind, it.charge.kind ].sort } }

    expect(kinds.uniq).to eq([ %w[colour metal] ])
  end

  it "gives a player the same arms every time" do
    first, second = Array.new(2) { described_class.new(8_139_502).then { [ it.field, it.charge, it.ordinary ] } }

    expect(first).to eq(second)
  end
end
