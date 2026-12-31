# frozen_string_literal: true

module Aoe4World
  # A player on AoE4 World. `profile_id` is nil when there is no such player.
  Player = Data.define(:profile_id, :name, :country, :rating, :last_game_at, :unavailable) do
    def self.from_reply(reply)
      from_data(reply.data, unavailable: reply.unavailable?)
    end

    def self.from_data(data, unavailable: false)
      ladders = data["modes"] || data["leaderboards"] || {}

      new(
        profile_id: data["profile_id"], name: data["name"], country: data["country"],
        rating: ladders.dig("rm_solo", "rating") || ladders.dig("rm_team", "rating"),
        last_game_at: data["last_game_at"]&.to_time, unavailable:
      )
    end

    def found?
      profile_id.present?
    end

    def unavailable?
      unavailable
    end
  end
end
