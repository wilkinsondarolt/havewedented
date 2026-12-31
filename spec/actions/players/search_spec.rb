# frozen_string_literal: true

require "rails_helper"

RSpec.describe Players::Search do
  describe ".call" do
    context "when the name matches players" do
      before { stub_search("a & b", [ player_data(1, "a & b", leaderboards: { rm_solo: { rating: 1500 } }) ]) }

      it "returns them with their rating" do
        expect(described_class.call(name: " a & b ").players)
          .to contain_exactly(have_attributes(profile_id: 1, name: "a & b", rating: 1500))
      end
    end

    context "when the name is too short" do
      it "returns nobody without asking AoE4 World" do
        expect(described_class.call(name: "a").players).to eq([])
      end
    end

    context "when AoE4 World is down" do
      before { stub_request(:get, /search/).to_return(status: 503) }

      it "fails with a message" do
        expect(described_class.call(name: "beasty").error).to eq("AoE4 World isn't answering. Try again in a minute.")
      end
    end
  end
end
