# frozen_string_literal: true

# Reads the games two players were both in, against each other or on the same team. Does nothing until both
# sides are chosen. Fails when AoE4 World doesn't answer.
#
# @!attribute [r] player
#   @return [Aoe4World::Player, nil] one side
# @!attribute [r] opponent
#   @return [Aoe4World::Player, nil] the other side
#
# @example
#   result = Rivalries::TallyGames.call(player:, opponent:)
#   result.success? #=> true
#   result.rivalry.battles.size #=> 5
module Rivalries
  class TallyGames
    include ApplicationInteractor

    attributes :player, :opponent

    def call
      return unless player && opponent

      list = Aoe4World::GameHistory.new(player_id: player.profile_id, opponent_id: opponent.profile_id).call
      fail!(error: t(".unavailable")) if list.unavailable?

      success(rivalry: Rivalry.new(player:, opponent:, games: list.games, total_count: list.total_count))
    end
  end
end
