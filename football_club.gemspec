# frozen_string_literal: true

require_relative "lib/football_club/version"

Gem::Specification.new do |spec|
  spec.name = "football_club"
  spec.version = FootballClub::VERSION
  spec.authors = ["luccafort"]
  spec.summary = "Season-by-season football club data (Premier League) for tests and FactoryBot"
  spec.description = "FootballClub::PremierLeague[2026] returns the clubs of that season with names, codes, cities and stadiums. Ships an optional FactoryBot factory."
  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir["lib/**/*.rb", "data/**/*.yml", "README.md"]
  spec.require_paths = ["lib"]
end
