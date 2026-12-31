# frozen_string_literal: true

module Aoe4World
  class GameList
    Contestant = Data.define(:profile_id, :name, :civilization, :result) do
      def self.from_data(data)
        new(**data.symbolize_keys.slice(*members).reverse_merge(members.index_with(nil)))
      end
    end
  end
end
