# frozen_string_literal: true

module Aoe4World
  class PlayerSearch
    attr_reader :name

    def initialize(name)
      @name = name
    end

    def call
      PlayerList.new(Client.new.find("players/search", params: { query: name }, expires_in: 10.minutes))
    end
  end
end
