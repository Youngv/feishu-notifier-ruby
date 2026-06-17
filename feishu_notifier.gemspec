require_relative "lib/feishu_notifier/version"

Gem::Specification.new do |spec|
  spec.name = "feishu_notifier"
  spec.version = FeishuNotifier::VERSION
  spec.authors = ["Victor Yang"]
  spec.summary = "Send Feishu text and card notifications from Ruby."
  spec.description = "A small Ruby client and CLI for sending Feishu app notifications with text and custom card levels."
  spec.homepage = "https://github.com/Youngv/feishu-notifier-ruby"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata = {
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir.chdir(__dir__) do
    Dir.glob(%w[
      bin/feishu-notifier
      lib/**/*.rb
      LICENSE
      README.md
    ])
  end
  spec.bindir = "bin"
  spec.executables = ["feishu-notifier"]
  spec.require_paths = ["lib"]

  spec.add_development_dependency "minitest", "~> 5.25"
  spec.add_development_dependency "rake", "~> 13.2"
end
