# frozen_string_literal: true

module Aoe4World
  class PlayerProfile
    attr_reader :profile_id

    def initialize(profile_id)
      @profile_id = profile_id.to_i
    end

    def call
      Player.from_reply(Client.new.find("players/#{profile_id}", expires_in: 10.minutes))
    end
  end
end
