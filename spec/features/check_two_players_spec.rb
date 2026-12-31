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

  context "when a name is typed but not picked" do
    it "stays on the form" do
      fill_in "You", with: "beasty"
      expect(page).to have_css("[role=option]")
      click_button "Check"

      expect(page).to have_current_path("/").and have_css("h1", text: "Have we dented?")
    end
  end
end
