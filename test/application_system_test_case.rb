require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  # ローカルでもCIと同じChrome 157に固定する（Selenium ManagerがChrome for Testingを自動取得する）
  # Capybaraの対応待ちの暫定対応のため、#555 で固定を外す際にあわせて削除する
  ENV["SE_BROWSER_VERSION"] ||= "157" unless ENV["CI"]

  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
