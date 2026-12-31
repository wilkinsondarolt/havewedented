# frozen_string_literal: true

module Components
  class Shield < Components::Base
    attr_reader :player, :dents

    def initialize(player: nil, dents: 0)
      @player = player
      @dents = dents
    end

    def view_template
      svg(viewbox: "0 0 200 244", class: [ "shield", ("shield--blank" unless player) ], role: "img",
          aria: { label: }) do |s|
        if player
          s.g(clip_path: "url(##{Components::ShieldOutline::ID})") do
            s.path(d: Components::ShieldOutline::PATH, fill: arms.field.hex)
            s.path(d: arms.ordinary.path, fill: arms.charge.hex)
            battering.dents.each_with_index { |dent, index| Components::Dent(dent:, index:) }
          end
        end
        s.path(d: Components::ShieldOutline::PATH, class: "shield__rim")
      end
    end

    private

    def label
      player ? t(".label", name: player.name, count: dents) : t(".blank")
    end

    def arms
      @arms ||= CoatOfArms.new(player.profile_id)
    end

    def battering
      Battering.new(profile_id: player.profile_id, count: dents)
    end
  end
end
