# frozen_string_literal: true

# The games `player` and `opponent` were both in. Only `battles`, the ones on opposite sides, count towards the
# score; the ones they played on the same team are `allied_games`.
Rivalry = Data.define(:player, :opponent, :games, :total_count) do
  def battles
    games.select { |game| game.opposed?(player, opponent) }
  end

  def allied_games
    games - battles
  end

  def met?
    battles.any?
  end

  def wins_of(player)
    battles.count { |game| game.won_by?(player) }
  end

  def losses_of(player)
    battles.select { |game| game.lost_by?(player) }
  end

  def allied_wins
    allied_games.count { |game| game.won_by?(player) }
  end

  def leader
    [ player, opponent ].max_by { |side| wins_of(side) } unless tied?
  end

  def tied?
    wins_of(player) == wins_of(opponent)
  end

  def score
    [ wins_of(player), wins_of(opponent) ].sort.reverse
  end

  def truncated?
    total_count > games.size
  end
end
