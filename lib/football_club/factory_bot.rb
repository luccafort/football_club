# frozen_string_literal: true

require "factory_bot"
require "football_club"

# FactoryBot.reload でも消えないよう、定義ファイルの探索パスに追加する
FactoryBot.definition_file_paths << File.expand_path("factory_bot/factories", __dir__)
