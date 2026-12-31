# frozen_string_literal: true

require "rails_helper"

RSpec.describe Aoe4World::GameHistory do
  subject(:history) { described_class.new(player_id: 1, opponent_id: 2).call }

  describe "#call" do
    context "when the games fit in one page" do
      before { stub_games(1, 2, [ game_data(10, winner: 1, loser: 2) ]) }

      it "returns them" do
        expect(history.games.map(&:game_id)).to eq([ 10 ])
      end
    end

    context "when there are more pages" do
      before do
        stub_games(1, 2, [ game_data(10, winner: 1, loser: 2) ], next_page: 2, total_count: 2)
        stub_games(1, 2, [ game_data(11, winner: 2, loser: 1) ], page: 2, total_count: 2)
      end

      it "returns the games of every page" do
        expect(history.games.map(&:game_id)).to eq([ 10, 11 ])
      end
    end

    context "when there are more pages than it reads" do
      before do
        (1..described_class::MAX_PAGES).each do |page|
          stub_games(1, 2, [ game_data(page, winner: 1, loser: 2) ], page:, next_page: page + 1, total_count: 99)
        end
      end

      it "stops at the limit and keeps the real total" do
        expect([ history.games.size, history.total_count ]).to eq([ described_class::MAX_PAGES, 99 ])
      end
    end

    context "when a later page fails" do
      before do
        stub_games(1, 2, [ game_data(10, winner: 1, loser: 2) ], next_page: 2)
        stub_request(:get, "#{Aoe4WorldHelper::API}players/1/games")
          .with(query: { opponent_profile_id: 2, page: 2 }).to_return(status: 500)
      end

      it "is unavailable" do
        expect(history).to be_unavailable
      end
    end
  end
end
