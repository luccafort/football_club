# frozen_string_literal: true

require "minitest/autorun"
require "football_club/factory_bot"

FactoryBot.find_definitions

class FactoryBotIntegrationTest < Minitest::Test
  include FactoryBot::Syntax::Methods

  def test_builds_a_team_from_the_latest_season
    team = build(:premier_league_team)
    assert_includes FootballClub::PremierLeague.latest.teams, team
  end

  def test_season_can_be_chosen
    team = build(:premier_league_team, season: 2025)
    assert_includes FootballClub::PremierLeague[2025].teams, team
  end

  def test_survives_reload
    FactoryBot.reload
    assert_kind_of FootballClub::Team, build(:premier_league_team)
  end
end
