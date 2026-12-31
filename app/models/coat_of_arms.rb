# frozen_string_literal: true

# The heraldry painted on a player's shield. It is drawn from the profile id, so a player always carries the
# same arms, and it keeps the rule of tincture: a metal on a colour or a colour on a metal, never two alike.
class CoatOfArms
  attr_reader :field, :charge, :ordinary

  def initialize(profile_id)
    random = Random.new(profile_id)
    tinctures = [ Tincture.metals.sample(random:), Tincture.colours.sample(random:) ]
    @field, @charge = tinctures.shuffle(random:)
    @ordinary = Ordinary.all.sample(random:)
  end
end
