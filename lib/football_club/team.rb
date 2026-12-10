# frozen_string_literal: true

module FootballClub
  Team = Data.define(:key, :name, :short_name, :tla, :city, :stadium, :founded) do
    def to_s = name
  end
end
