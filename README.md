# football_club

プレミアリーグの所属クラブ情報をシーズンごとに返す Gem です。テストデータや FactoryBot の factory で、実在のクラブ名を使いたいときのためのものです。

```ruby
require "football_club"

season = FootballClub::PremierLeague[2026]   # 2026/27 シーズン
season.label        # => "2026/27"
season.team_names   # => ["Arsenal", "Aston Villa", ..., "Tottenham Hotspur"]
season["ARS"]       # => #<data FootballClub::Team key="arsenal", name="Arsenal", tla="ARS", stadium="Emirates Stadium", ...>
season[:hull_city].stadium  # => "MKM Stadium"
season.sample       # ランダムに1クラブ
season.map(&:tla)   # Season は Enumerable

FootballClub::PremierLeague.years   # => [2025, 2026]
FootballClub::PremierLeague.latest  # => 2026/27 シーズン
FootballClub::PremierLeague[1992]   # => FootballClub::UnknownSeasonError
```

- 年はシーズン開始年です（`2026` → 2026/27）。
- Ruby の定数は数字で始められないため、`FootballClub::PremierLeague::2026` ではなく `FootballClub::PremierLeague[2026]` と書きます。
- `Team` の属性: `key`, `name`, `short_name`, `tla`, `city`, `stadium`, `founded`。

## FactoryBot

```ruby
# Gemfile
gem "football_club", require: "football_club/factory_bot", group: :test
```

`require "football_club/factory_bot"` で `:premier_league_team` factory が使えるようになります。

```ruby
build(:premier_league_team)                # 最新シーズンからランダムに1クラブ
build(:premier_league_team, season: 2025)  # シーズン指定

# 自前の factory で使う
FactoryBot.define do
  factory :club do
    transient { pl_team { FootballClub::PremierLeague[2026].sample } }
    name  { pl_team.name }
    code  { pl_team.tla }

    sequence(:unique_name) { |n| FootballClub::PremierLeague[2026].team_names[(n - 1) % 20] }
  end
end
```

## 収録データ

| シーズン | クラブ数 |
|---|---|
| 2025/26 | 20 |
| 2026/27 | 20（昇格: Coventry City, Ipswich Town, Hull City ／ 降格: West Ham United, Burnley, Wolverhampton Wanderers） |

データは `data/premier_league/teams.yml`（クラブの基本情報）と `seasons.yml`（シーズンごとの所属クラブ）にあります。新しいシーズンを足すときは `seasons.yml` に年とクラブのキーを追加し、新しいクラブなら `teams.yml` にも追加してください。スタジアム名は 2026年12月時点のものです。

## 開発

```sh
bundle install
bundle exec rake test
```
