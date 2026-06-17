module FeishuNotifier
  Config = Data.define(:app_id, :app_secret, :user_id, :base_url) do
    DEFAULT_BASE_URL = "https://open.feishu.cn".freeze

    def self.from_env(env = ENV)
      new(
        app_id: fetch_required(env, "FEISHU_APP_ID"),
        app_secret: fetch_required(env, "FEISHU_APP_SECRET"),
        user_id: fetch_required(env, "FEISHU_USER_ID"),
        base_url: env.fetch("FEISHU_BASE_URL", DEFAULT_BASE_URL)
      )
    end

    def self.fetch_required(env, key)
      value = env[key].to_s.strip
      raise ArgumentError, "Missing required environment variable: #{key}" if value.empty?

      value
    end
  end
end
