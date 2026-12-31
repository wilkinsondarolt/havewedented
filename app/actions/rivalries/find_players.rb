# frozen_string_literal: true

# Finds the two sides of a rivalry. A side with no id stays nil. Fails when a player doesn't exist, when both
# sides are the same player, or when AoE4 World doesn't answer.
#
# @!attribute [r] player_id
#   @return [String, nil] the AoE4 World profile id of one side
# @!attribute [r] opponent_id
#   @return [String, nil] the AoE4 World profile id of the other side
#
# @example
#   result = Rivalries::FindPlayers.call(player_id: "8139502", opponent_id: "1102458")
#   result.success? #=> true
#   result.player.name #=> "Beasty"
module Rivalries
  class FindPlayers
    include ApplicationInteractor

    attributes :player_id, :opponent_id

    def call
      sides = [ player_id, opponent_id ].map { |id| Aoe4World::PlayerProfile.new(id).call if id.present? }
      player, opponent = sides.map { |side| side if side&.found? }
      success(player:, opponent:)

      check(sides.compact)
    end

    private

    def check(sides)
      fail!(error: t(".unavailable")) if sides.any?(&:unavailable?)
      fail!(error: t(".not_found")) unless sides.all?(&:found?)
      fail!(error: t(".same_player")) if sides.uniq(&:profile_id).size < sides.size
    end
  end
end
