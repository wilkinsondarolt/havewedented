# frozen_string_literal: true

module Components
  class Dent < Phlex::SVG
    attr_reader :dent, :index

    def initialize(dent:, index:)
      @dent = dent
      @index = index
    end

    def view_template
      g(class: "dent", style: "--order: #{index}") do
        polygon(points: dent.points(shift: dent.radius * 0.16), class: "dent__edge")
        polygon(points: dent.points, class: "dent__crater")
        polygon(points: dent.points(scale: 0.62, shift: dent.radius * 0.14), class: "dent__floor")
      end
    end
  end
end
