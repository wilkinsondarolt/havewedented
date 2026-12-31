# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Check two players" do
  before do
    stub_search("beasty", [ player_data(1, "Beasty") ])
    stub_search("marine", [ player_data(3, "Marine"), player_data(2, "MarineLorD") ])
    stub_player(1, "Beasty")
    stub_player(2, "MarineLorD")
    stub_games(1, 2, [ game_data(10, winner: 1, loser: 2) ])
    visit "/"
  end

  context "when both players are picked from the list" do
    it "shows their games" do
      fill_in "You", with: "beasty"
      find("[role=option]", text: "Beasty").click
      fill_in "Them", with: "marine"
      expect(page).to have_css("[role=option]", count: 2)
      find_field("Them").send_keys(:down, :down, :enter)
      click_button "Check"

      expect(page).to have_css("h1", text: "Yes, once.").and have_css(".side--opponent .dent", count: 1)
    end
  end

  context "when AoE4 World takes a while" do
    before do
      stub_request(:get, "#{Aoe4WorldHelper::API}players/2").to_return do
        sleep 1
        { body: player_data(2, "MarineLorD").to_json }
      end
    end

    it "shows that it is checking" do
      fill_in "You", with: "beasty"
      find("[role=option]", text: "Beasty").click
      fill_in "Them", with: "marine"
      find("[role=option]", text: "MarineLorD").click
      click_button "Check"

      expect(page).to have_button("Checking…", disabled: true).and have_css("form[aria-busy=true]")
      expect(page).to have_css("h1", text: "Yes, once.")
    end
  end

  context "when they fought more games than the list shows" do
    before { stub_games(1, 2, Array.new(12) { |id| game_data(id, winner: 1, loser: 2) }) }

    it "shows the latest ones and the rest on request" do
      visit "/rivalry?player=1&opponent=2"
      expect(page).to have_css("#battles .game", count: 10)
      click_button "Show 2 more games"

      expect(page).to have_css("#battles .game", count: 12).and have_no_button("Show 2 more games")
    end
  end

  context "when a name is typed but not picked" do
    it "stays on the form" do
      fill_in "You", with: "beasty"
      expect(page).to have_css("[role=option]")
      click_button "Check"

      expect(page).to have_current_path("/").and have_css("h1", text: "Have we dented?")
    end
  end
end
