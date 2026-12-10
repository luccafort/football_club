# frozen_string_literal: true

FactoryBot.define do
  factory :premier_league_team, class: "FootballClub::Team" do
    skip_create

    transient do
      season { FootballClub::PremierLeague.latest.year }
    end

    initialize_with { FootballClub::PremierLeague[season].sample }
  end
end
