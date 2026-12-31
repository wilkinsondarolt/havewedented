# frozen_string_literal: true

require "rails_helper"

RSpec.describe Battering do
  describe "#dents" do
    context "when no game was lost" do
      it "leaves the shield whole" do
        expect(described_class.new(profile_id: 1, count: 0).dents).to be_empty
      end
    end

    context "when hundreds of games were lost" do
      it "makes one dent per loss, all on the shield" do
        expect(described_class.new(profile_id: 1, count: 300).dents)
          .to have_attributes(size: 300).and all(have_attributes(x: be_between(28, 172), y: be_between(34, 206)))
      end
    end

    context "when it is drawn twice" do
      it "gives the same dents" do
        first, second = Array.new(2) { described_class.new(profile_id: 7, count: 5).dents.map(&:points) }

        expect(first).to eq(second)
      end
    end
  end
end
