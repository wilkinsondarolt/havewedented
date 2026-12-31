# frozen_string_literal: true

# Finds two players and the games they fought against each other.
#
# @!attribute [r] player_id
#   @return [String, nil] the AoE4 World profile id of one side
# @!attribute [r] opponent_id
#   @return [String, nil] the AoE4 World profile id of the other side
#
# @example
#   result = Rivalries::TallyFlow.call(player_id: "8139502", opponent_id: "1102458")
#   result.success? #=> true
#   result.rivalry #=> #<data Rivalry ...>
module Rivalries
  class TallyFlow
    include ApplicationOrganizer

    organize(Rivalries::FindPlayers, Rivalries::TallyGames)
  end
end
