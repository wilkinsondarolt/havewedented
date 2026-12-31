# frozen_string_literal: true

module Aoe4World
  class GameList
    Game = Data.define(:game_id, :started_at, :map, :kind, :teams) do
      def self.from_data(data)
        new(
          game_id: data["game_id"], started_at: data["started_at"].to_time, map: data["map"], kind: data["kind"],
          teams: data["teams"].map { |team| team.map { |member| Contestant.from_data(member["player"]) } }
        )
      end

      def contestant(player)
        teams.flatten.find { |contestant| contestant.profile_id == player.profile_id }
      end

      def allies_of(player)
        team = teams.find { |members| members.any? { |member| member.profile_id == player.profile_id } }
        team.to_a.reject { |member| member.profile_id == player.profile_id }
      end

      def won_by?(player)
        contestant(player)&.result == "win"
      end

      def lost_by?(player)
        contestant(player)&.result == "loss"
      end
    end
  end
end
