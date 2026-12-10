# frozen_string_literal: true

module FootballClub
  class Season
    include Enumerable

    attr_reader :league, :year, :teams

    def initialize(league:, year:, teams:)
      @league = league
      @year = year
      @teams = teams.freeze
      freeze
    end

    def label = format("%d/%02d", year, (year + 1) % 100)

    def each(&) = teams.each(&)

    def size = teams.size

    def team_names = teams.map(&:name)

    def [](code)
      code = code.to_s
      teams.find { |t| t.tla == code.upcase || t.key == code }
    end

    def fetch(code)
      self[code] or raise KeyError, "#{code} は #{league} #{label} に所属していません"
    end

    def sample(random: Random) = teams.sample(random:)

    def inspect = "#<#{self.class} #{league} #{label} (#{size} teams)>"
  end
end
