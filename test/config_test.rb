require "minitest/autorun"
require_relative "../lib/feishu_notifier/config"

class ConfigTest < Minitest::Test
  def test_builds_config_from_env
    config = FeishuNotifier::Config.from_env(
      "FEISHU_APP_ID" => "cli_xxx",
      "FEISHU_APP_SECRET" => "secret",
      "FEISHU_USER_ID" => "user_123"
    )

    assert_equal "cli_xxx", config.app_id
    assert_equal "secret", config.app_secret
    assert_equal "user_123", config.user_id
    assert_equal "https://open.feishu.cn", config.base_url
  end

  def test_requires_app_secret
    error = assert_raises(ArgumentError) do
      FeishuNotifier::Config.from_env(
        "FEISHU_APP_ID" => "cli_xxx",
        "FEISHU_USER_ID" => "user_123"
      )
    end

    assert_includes error.message, "FEISHU_APP_SECRET"
  end
end
