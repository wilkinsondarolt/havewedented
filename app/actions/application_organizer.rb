# frozen_string_literal: true

# Base concern for "flows": actions that run a fixed sequence of other
# actions (via `Interactor::Organizer`) inside a single shared
# {Interactor::Context}.
#
# Each step passed to `organize` runs in order and shares the same
# context, so a later step can read attributes set by an earlier step's
# `success`. If any step fails, the organizer halts.
#
# @example Defining a flow
#   module Rivalries
#     class TallyFlow
#       include ApplicationOrganizer
#
#       organize(Rivalries::FindPlayers, Rivalries::TallyGames)
#     end
#   end
module ApplicationOrganizer
  extend ActiveSupport::Concern

  included do
    include Interactor::Organizer
  end
end
