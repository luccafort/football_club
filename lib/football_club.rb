# frozen_string_literal: true

require_relative "football_club/version"
require_relative "football_club/team"
require_relative "football_club/season"

module FootballClub
  class UnknownSeasonError < StandardError; end
end

require_relative "football_club/premier_league"
