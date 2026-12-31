# frozen_string_literal: true

module Aoe4World
  # The games two players were both in, as opponents or as teammates, newest first.
  # `total_count` can be larger than `games.size`, because only the latest pages are read.
  class GameList
    attr_reader :replies

    def initialize(replies)
      @replies = replies
    end

    def games
      @games ||= replies.flat_map { |reply| reply.data.fetch("games", []) }.map { |game| Game.from_data(game) }
    end

    def total_count
      replies.first.data.fetch("total_count", 0)
    end

    def unavailable?
      replies.any?(&:unavailable?)
    end
  end
end
