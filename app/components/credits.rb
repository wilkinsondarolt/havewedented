# frozen_string_literal: true

module Components
  class Credits < Components::Base
    def view_template
      footer(class: "credits") do
        p do
          plain t(".data")
          whitespace
          a(href: AOE4_WORLD_URL) { t(".source") }
        end
      end
    end
  end
end
