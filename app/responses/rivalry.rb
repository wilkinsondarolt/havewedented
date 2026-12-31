# frozen_string_literal: true

# The games `player` and `opponent` fought against each other, and who won them.
Rivalry = Data.define(:player, :opponent, :games, :total_count) do
  def met?
    games.any?
  end

  def wins_of(player)
    games.count { |game| game.won_by?(player) }
  end

  def losses_of(player)
    games.select { |game| game.lost_by?(player) }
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
