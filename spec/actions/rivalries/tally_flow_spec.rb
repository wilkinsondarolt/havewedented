# frozen_string_literal: true

require "rails_helper"

RSpec.describe Rivalries::TallyFlow do
  describe ".call" do
    context "when both players exist" do
      before do
        stub_player(1, "Beasty")
        stub_player(2, "MarineLorD")
        stub_games(1, 2, [
          game_data(10, winner: 1, loser: 2), game_data(11, winner: 1, loser: 2), game_data(12, winner: 2, loser: 1)
        ])
      end

      it "tallies who won their games" do
        rivalry = described_class.call(player_id: "1", opponent_id: "2").rivalry

        expect(rivalry).to have_attributes(score: [ 2, 1 ], leader: rivalry.player)
      end
    end

    context "when only one side is chosen" do
      before { stub_player(1, "Beasty") }

      it "returns that player and no rivalry" do
        result = described_class.call(player_id: "1", opponent_id: "")

        expect([ result.success?, result.player.name, result.rivalry ]).to eq([ true, "Beasty", nil ])
      end
    end

    context "when a player doesn't exist" do
      before do
        stub_player(1, "Beasty")
        stub_request(:get, "#{Aoe4WorldHelper::API}players/9").to_return(status: 404)
      end

      it "fails and keeps the player it found" do
        expect(described_class.call(player_id: "1", opponent_id: "9"))
          .to have_attributes(error: /doesn't know/, player: have_attributes(name: "Beasty"))
      end
    end

    context "when both sides are the same player" do
      before { stub_player(1, "Beasty") }

      it "fails with a message" do
        expect(described_class.call(player_id: "1", opponent_id: "1").error).to start_with("Both sides are the same")
      end
    end

    context "when the games can't be read" do
      before do
        stub_player(1, "Beasty")
        stub_player(2, "MarineLorD")
        stub_request(:get, %r{players/1/games}).to_timeout
      end

      it "fails with a message" do
        expect(described_class.call(player_id: "1", opponent_id: "2").error).to start_with("AoE4 World isn't answering")
      end
    end
  end
end
