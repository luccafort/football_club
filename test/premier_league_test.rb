# frozen_string_literal: true

require "minitest/autorun"
require "football_club"

class PremierLeagueTest < Minitest::Test
  def season = FootballClub::PremierLeague[2026]

  def test_2026_season_has_promoted_clubs_and_not_relegated_ones
    assert_equal "2026/27", season.label
    assert_equal 20, season.size
    assert_includes season.team_names, "Coventry City"
    assert_includes season.team_names, "Hull City"
    assert_includes season.team_names, "Ipswich Town"
    refute_includes season.team_names, "West Ham United"
  end

  def test_every_season_has_twenty_unique_clubs
    FootballClub::PremierLeague.years.each do |year|
      s = FootballClub::PremierLeague[year]
      assert_equal 20, s.map(&:tla).uniq.size, "#{year} season"
    end
  end

  def test_lookup_by_tla_or_key
    assert_equal "Arsenal", season["ars"].name
    assert_equal "Emirates Stadium", season[:arsenal].stadium
    assert_nil season["WHU"]
    assert_raises(KeyError) { season.fetch("WHU") }
  end

  def test_accepts_string_year_and_rejects_unknown_season
    assert_same season, FootballClub::PremierLeague["2026"]
    error = assert_raises(FootballClub::UnknownSeasonError) { FootballClub::PremierLeague[1992] }
    assert_match "2025, 2026", error.message
  end

  def test_latest_and_sample
    assert_equal 2026, FootballClub::PremierLeague.latest.year
    assert_equal season.sample(random: Random.new(1)), season.sample(random: Random.new(1))
    assert_kind_of FootballClub::Team, season.sample
  end

  def test_season_and_team_are_immutable
    assert season.frozen?
    assert season.teams.frozen?
    assert_raises(NoMethodError) { season.first.name = "x" }
  end
end
