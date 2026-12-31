# frozen_string_literal: true

require "rails_helper"

RSpec.describe Aoe4World::Client do
  let(:url) { "#{described_class::API_URL}players/1" }

  describe "#find" do
    context "when AoE4 World answers" do
      before { stub_request(:get, url).to_return(body: { name: "Beasty" }.to_json) }

      it "returns the data" do
        expect(described_class.new.find("players/1").data).to eq("name" => "Beasty")
      end
    end

    context "when the record doesn't exist" do
      before { stub_request(:get, url).to_return(status: 404) }

      it "is available but has no data" do
        expect(described_class.new.find("players/1")).to have_attributes(unavailable?: false, data: {})
      end
    end

    context "when the answer isn't JSON" do
      before { stub_request(:get, url).to_return(body: "<html>") }

      it "is unavailable" do
        expect(described_class.new.find("players/1")).to be_unavailable
      end
    end

    context "when the request times out" do
      before { stub_request(:get, url).to_timeout }

      it "is unavailable" do
        expect(described_class.new.find("players/1")).to be_unavailable
      end
    end

    context "when caching is on" do
      before { allow(Rails).to receive(:cache).and_return(ActiveSupport::Cache::MemoryStore.new) }

      context "and AoE4 World answered before" do
        before { stub_request(:get, url).to_return(body: { name: "Beasty" }.to_json) }

        it "asks only once" do
          2.times { described_class.new.find("players/1") }

          expect(a_request(:get, url)).to have_been_made.once
        end
      end

      context "and AoE4 World failed before" do
        before { stub_request(:get, url).to_return({ status: 500 }, { body: { name: "Beasty" }.to_json }) }

        it "asks again" do
          described_class.new.find("players/1")

          expect(described_class.new.find("players/1").data).to eq("name" => "Beasty")
        end
      end
    end
  end
end
