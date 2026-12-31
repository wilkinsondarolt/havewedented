# frozen_string_literal: true

module Components
  class ShieldOutline < Components::Base
    ID = "shield-outline"
    PATH = "M10 12H190V110C190 172 152 212 100 232C48 212 10 172 10 110Z"

    def view_template
      svg(width: 0, height: 0, class: "shield-outline", aria: { hidden: "true" }) do |s|
        s.defs { s.clipPath(id: ID) { s.path(d: PATH) } }
      end
    end
  end
end
