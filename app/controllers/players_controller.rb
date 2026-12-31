# frozen_string_literal: true

class PlayersController < ApplicationController
  def index
    result = Players::Search.call(name: params[:name].to_s)

    render Components::Players::Options.new(players: result.players, error: result.error), layout: false
  end
end
