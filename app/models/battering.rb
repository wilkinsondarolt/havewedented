# frozen_string_literal: true

# Spreads one dent per lost game over a shield. The same player and games always give the same dents. Each dent
# goes to the emptiest of a few random spots, so they stay apart until the shield fills up.
class Battering
  RADIUS = 5.0..19.0
  CROWDING = 52
  CANDIDATES = 14
  TOP = 34
  SHOULDER = 110
  BOTTOM = 206
  HALF_WIDTH = 72

  attr_reader :profile_id, :count

  def initialize(profile_id:, count:)
    @profile_id = profile_id
    @count = count
  end

  def dents
    @dents ||= Array.new(count).each_with_object([]) do |_, dents|
      x, y = Array.new(CANDIDATES) { spot }.max_by { |candidate| clearance(candidate, dents) }
      dents << Dent.new(x:, y:, radius: radius * random.rand(0.8..1.2), random:)
    end
  end

  private

  def random
    @random ||= Random.new(profile_id)
  end

  def radius
    (CROWDING / Math.sqrt(count + 4)).clamp(RADIUS)
  end

  def spot
    y = random.rand(TOP.to_f..BOTTOM.to_f)
    reach = half_width(y)
    [ 100 + random.rand(-reach..reach), y ]
  end

  def half_width(y)
    return HALF_WIDTH.to_f if y <= SHOULDER

    HALF_WIDTH * Math.sqrt(1 - (((y - SHOULDER) / (BOTTOM - SHOULDER + 8.0))**2))
  end

  def clearance(candidate, dents)
    dents.map { |dent| Math.hypot(candidate[0] - dent.x, candidate[1] - dent.y) }.min || 0
  end
end
