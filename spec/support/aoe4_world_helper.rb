# frozen_string_literal: true

module Aoe4WorldHelper
  API = Aoe4World::Client::API_URL

  def player_data(id, name, **)
    { profile_id: id, name:, country: "br", ** }
  end

  def game_data(id, winner:, loser:, **)
    {
      game_id: id, started_at: "2026-04-11T23:36:35.000Z", map: "High View", kind: "rm_1v1",
      teams: [
        [ { player: { profile_id: winner, name: "Winner", result: "win", civilization: "english" } } ],
        [ { player: { profile_id: loser, name: "Loser", result: "loss", civilization: "jeanne_darc" } } ]
      ], **
    }
  end

  def allied_game_data(id, *teammates, result: "win")
    team = teammates.map do |profile_id|
      { player: { profile_id:, name: "Teammate", result:, civilization: "english" } }
    end
    foe = { player: { profile_id: 99, name: "Foe", result: result == "win" ? "loss" : "win", civilization: "rus" } }

    game_data(id, winner: nil, loser: nil, kind: "rm_2v2", teams: [ team, [ foe ] ])
  end

  def stub_player(id, name)
    stub_request(:get, "#{API}players/#{id}").to_return(body: player_data(id, name).to_json)
  end

  def stub_search(query, players)
    stub_request(:get, "#{API}players/search").with(query: { query: }).to_return(body: { players: }.to_json)
  end

  def stub_games(player_id, opponent_id, games, page: 1, **)
    stub_request(:get, "#{API}players/#{player_id}/games")
      .with(query: { opponent_profile_id: opponent_id, page: })
      .to_return(body: { games:, total_count: games.size, next_page: nil, ** }.to_json)
  end
end
