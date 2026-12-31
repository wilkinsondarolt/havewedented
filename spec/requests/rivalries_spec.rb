# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Rivalries" do
  let(:page) { Capybara::Node::Simple.new(response.body) }

  before do
    stub_player(1, "Beasty")
    stub_player(2, "<b>Marine</b>")
  end

  describe "GET /rivalry" do
    context "when the players met" do
      before do
        stub_games(1, 2, games)
        get "/rivalry", params: { player: 1, opponent: 2 }
      end

      context "and one of them leads" do
        let(:games) { [ game_data(10, winner: 1, loser: 2) ] }

        it "says who leads" do
          expect(page).to have_css("h1", text: "Yes, once.").and have_text("Beasty leads 1 to 0.")
        end

        it "links to the game" do
          expect(page).to have_link("High View", href: "https://aoe4world.com/players/1/games/10")
        end

        it "names the civilizations" do
          expect(page).to have_css(".corner--won", text: "English").and have_text("Jeanne d'Arc")
        end

        it "escapes player names" do
          expect(response.body).not_to include("<b>Marine</b>")
        end
      end

      context "and they won as many games each" do
        let(:games) { [ game_data(10, winner: 1, loser: 2), game_data(11, winner: 2, loser: 1) ] }

        it "says they are even" do
          expect(page).to have_css("h1", text: "Yes, twice.").and have_text("All square at 1 each.")
        end
      end

      context "and they had allies" do
        let(:games) do
          [ game_data(10, winner: 1, loser: 2, kind: "rm_2v2", teams: [
            [ { player: { profile_id: 1, name: "Beasty", result: "win", civilization: "english" } },
              { player: { profile_id: 3, name: "Hendrikson", result: "win", civilization: "rus" } } ],
            [ { player: { profile_id: 2, name: "Marine", result: "loss", civilization: "french" } } ]
          ]) ]
        end

        it "names them" do
          expect(page).to have_css(".corner--player", text: "with Hendrikson")
        end
      end
    end

    context "when they fought as many games as the list shows" do
      before do
        stub_games(1, 2, Array.new(10) { |id| game_data(id, winner: 1, loser: 2) })
        get "/rivalry", params: { player: 1, opponent: 2 }
      end

      it "lists them all without a button for more" do
        expect(page).to have_css("#battles .game:not([hidden])", count: 10).and have_no_css(".log__more")
      end
    end

    context "when the players never met" do
      before do
        stub_games(1, 2, [])
        get "/rivalry", params: { player: 1, opponent: 2 }
      end

      it "says not yet" do
        expect(page).to have_css("h1", text: "Not yet.").and have_no_css(".log")
      end
    end

    context "when they played on the same team" do
      before do
        stub_games(1, 2, games, total_count:)
        get "/rivalry", params: { player: 1, opponent: 2 }
      end

      let(:allied) { [ allied_game_data(20, 1, 2), allied_game_data(21, 1, 2, result: "loss") ] }
      let(:games) { allied }
      let(:total_count) { games.size }

      context "and never against each other" do
        it "says not yet and leaves the shields whole" do
          expect(page).to have_css("h1", text: "Not yet.").and have_no_css(".dent, #battles")
        end

        it "counts the games they shared a team in" do
          expect(page).to have_link("They shared a team in 2 games and won 1.", href: "#together")
        end

        it "lists them with their date" do
          expect(page).to have_css("#together .game", count: 2).and have_css("#together time", text: "11 Apr 2026")
        end

        it "puts both players on the same side, against the other team" do
          expect(page).to have_css("#together .team--shared li", text: "Teammate", count: 4)
            .and have_css("#together .team--rivals li", text: "Foe Rus", count: 2)
        end

        it "marks the team that won each game" do
          expect(page).to have_css(".team--shared.team--won", text: "Won", count: 1)
            .and have_css(".team--rivals.team--won", text: "Won", count: 1)
        end
      end

      context "and also against each other" do
        let(:games) { [ *allied, game_data(10, winner: 1, loser: 2) ] }

        it "scores only the games against each other" do
          expect(page).to have_css("h1", text: "Yes, once.").and have_text("Beasty leads 1 to 0.")
        end

        it "lists only the games against each other" do
          expect(page).to have_css("#battles .game", count: 1).and have_css(".dent", count: 1)
        end
      end

      context "and there are more games than it reads" do
        let(:total_count) { 600 }

        it "doesn't claim they never met" do
          expect(page).to have_css("h1", text: "Not lately.")
        end
      end
    end

    context "when AoE4 World is down" do
      before do
        stub_request(:get, /aoe4world/).to_return(status: 500)
        get "/rivalry", params: { player: 1, opponent: 2 }
      end

      it "says so" do
        expect(page).to have_css("[role=alert]", text: "AoE4 World isn't answering.")
      end
    end
  end

  describe "GET /search" do
    context "when it is an old link with both players" do
      it "redirects to the rivalry" do
        get "/search", params: { search: { player: 1, opponent: 2 } }

        expect(response).to redirect_to("/rivalry?opponent=2&player=1")
      end
    end

    context "when it has no players" do
      it "redirects to the empty form" do
        get "/search"

        expect(response).to redirect_to("/rivalry")
      end
    end
  end
end
