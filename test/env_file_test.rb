require "minitest/autorun"
require "tempfile"
require_relative "../lib/feishu_notifier/env_file"

class EnvFileTest < Minitest::Test
  def test_loads_key_values_and_ignores_comments
    file = Tempfile.new("feishu-env")
    file.write(<<~ENV_FILE)
      # ignored
      FEISHU_APP_ID=cli_xxx
      FEISHU_USER_ID="user_123"
    ENV_FILE
    file.close

    with_clean_env("FEISHU_APP_ID", "FEISHU_USER_ID") do
      FeishuNotifier::EnvFile.load(file.path)

      assert_equal "cli_xxx", ENV.fetch("FEISHU_APP_ID")
      assert_equal "user_123", ENV.fetch("FEISHU_USER_ID")
    end
  ensure
    file&.unlink
  end

  private

  def with_clean_env(*keys)
    previous = keys.to_h { |key| [key, ENV[key]] }
    keys.each { |key| ENV.delete(key) }
    yield
  ensure
    previous.each { |key, value| value.nil? ? ENV.delete(key) : ENV[key] = value }
  end
end
