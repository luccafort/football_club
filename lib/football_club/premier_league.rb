# frozen_string_literal: true

require "yaml"

module FootballClub
  module PremierLeague
    NAME = "Premier League"
    DATA_DIR = File.expand_path("../../data/premier_league", __dir__)

    teams = YAML.safe_load_file(File.join(DATA_DIR, "teams.yml")).to_h do |key, attrs|
      [key, Team.new(key:, **attrs.transform_keys(&:to_sym))]
    end

    SEASONS = YAML.safe_load_file(File.join(DATA_DIR, "seasons.yml")).to_h do |year, keys|
      [year, Season.new(league: NAME, year:, teams: keys.map { |k| teams.fetch(k) })]
    end.freeze

    class << self
      # year はシーズン開始年（2026 → 2026/27 シーズン）
      def [](year)
        SEASONS.fetch(Integer(year)) do
          raise UnknownSeasonError, "#{NAME} の #{year} シーズンのデータはありません（対応: #{years.join(', ')}）"
        end
      end

      alias season []

      def years = SEASONS.keys.sort

      def latest = SEASONS.fetch(years.last)
    end
  end
end
