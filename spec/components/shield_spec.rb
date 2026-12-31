# frozen_string_literal: true

require "rails_helper"

RSpec.describe Components::Shield do
  let(:player) { Aoe4World::Player.from_data({ "profile_id" => 1, "name" => "Beasty" }) }

  context "when the player lost games" do
    before { render described_class.new(player:, dents: 3) }

    it "draws a dent for each" do
      expect(page).to have_css("svg[aria-label=\"Beasty's shield, 3 dents\"] .dent", count: 3)
    end
  end

  context "when there is no player" do
    before { render described_class.new }

    it "draws a blank shield" do
      expect(page).to have_css("svg.shield--blank[aria-label='Blank shield']")
    end
  end
end
