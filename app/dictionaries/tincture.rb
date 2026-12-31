# frozen_string_literal: true

class Tincture < Dictionary
  self.data = [
    { id: "or", kind: "metal", hex: "#f7b91c" },
    { id: "argent", kind: "metal", hex: "#e9eef2" },
    { id: "azure", kind: "colour", hex: "#2f6fe0" },
    { id: "gules", kind: "colour", hex: "#dd3340" },
    { id: "vert", kind: "colour", hex: "#1c8a52" },
    { id: "purpure", kind: "colour", hex: "#7d3a9c" },
    { id: "sable", kind: "colour", hex: "#2a2430" }
  ]

  enum_accessor :id

  def self.metals
    all.select { |tincture| tincture.kind == "metal" }
  end

  def self.colours
    all.select { |tincture| tincture.kind == "colour" }
  end
end
