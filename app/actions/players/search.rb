# frozen_string_literal: true

# Finds the AoE4 World players whose name matches what was typed. Fails when AoE4 World doesn't answer.
#
# @!attribute [r] name
#   @return [String, nil] part of a player's name; shorter than {MIN_LENGTH} finds nobody
#
# @example
#   result = Players::Search.call(name: "beasty")
#   result.success? #=> true
#   result.players.first.name #=> "Beasty"
module Players
  class Search
    include ApplicationInteractor

    MIN_LENGTH = 2
    LIMIT = 8

    attributes :name

    def call
      query = name.to_s.strip
      return success(players: []) if query.length < MIN_LENGTH

      list = Aoe4World::PlayerSearch.new(query).call
      fail!(error: t(".unavailable")) if list.unavailable?

      success(players: list.players.first(LIMIT))
    end
  end
end
