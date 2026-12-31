# frozen_string_literal: true

class RivalriesController < ApplicationController
  def show
    result = Rivalries::TallyFlow.call(player_id: params[:player].to_s, opponent_id: params[:opponent].to_s)

    render Views::Rivalries::Show.new(
      player: result.player, opponent: result.opponent, rivalry: result.rivalry, error: result.error
    )
  end
end
