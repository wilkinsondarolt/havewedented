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

      def team_of(player)
        teams.find { |members| members.any? { |member| member.profile_id == player.profile_id } }
      end

      def opposed?(player, opponent)
        sides = [ team_of(player), team_of(opponent) ]
        sides.all? && !sides.first.equal?(sides.last)
      end

      def allies_of(player)
        team_of(player).to_a.reject { |member| member.profile_id == player.profile_id }
      end

      def rivals_of(player)
        teams.reject { |team| team.equal?(team_of(player)) }.flatten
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
