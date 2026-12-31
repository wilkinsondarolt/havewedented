# frozen_string_literal: true

# One battered spot on a shield: a jagged crater around `x`, `y` in the shield's 200x240 drawing.
class Dent
  CORNERS = 9
  JITTER = 0.62..1.15

  attr_reader :x, :y, :radius, :shape

  def initialize(x:, y:, radius:, random:)
    @x = x
    @y = y
    @radius = radius
    @shape = Array.new(CORNERS) { |corner| [ corner * 2 * Math::PI / CORNERS, random.rand(JITTER) ] }
  end

  def points(scale: 1, shift: 0)
    shape.map { |angle, reach|
      distance = radius * reach * scale
      left = x + shift + (Math.cos(angle) * distance)
      top = y + shift + (Math.sin(angle) * distance)
      "#{left.round(1)},#{top.round(1)}"
    }.join(" ")
  end
end
