# frozen_string_literal: true

module Labels
  AOE4_WORLD_URL = "https://aoe4world.com"

  def civilization_label(civilization)
    I18n.t("civilizations.#{civilization}", default: civilization.to_s.titleize)
  end

  def kind_label(kind)
    I18n.t("game_kinds.#{kind}", default: kind.to_s.humanize)
  end

  def aoe4_world_game_url(player, game)
    "#{AOE4_WORLD_URL}/players/#{player.profile_id}/games/#{game.game_id}"
  end

  def aoe4_world_player_url(player)
    "#{AOE4_WORLD_URL}/players/#{player.profile_id}"
  end
end
