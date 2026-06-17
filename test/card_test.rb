require "minitest/autorun"
require_relative "../lib/feishu_notifier/card"

class CardTest < Minitest::Test
  def test_builds_card_reference_by_id
    card = FeishuNotifier::Card.by_id("AAqN31vFchejk")

    assert_equal "card", card.fetch(:type)
    assert_equal "AAqN31vFchejk", card.fetch(:data).fetch(:card_id)
  end

  def test_builds_template_reference
    card = FeishuNotifier::Card.template("AAqN31vFchejk")

    assert_equal "template", card.fetch(:type)
    assert_equal "AAqN31vFchejk", card.fetch(:data).fetch(:template_id)
    assert_equal({}, card.fetch(:data).fetch(:template_variable))
  end

  def test_builds_simple_interactive_card
    card = FeishuNotifier::Card.simple(title: "Ruby 通知", text: "AAqN31vFchejk")

    assert_equal true, card.fetch(:config).fetch(:wide_screen_mode)
    assert_equal "blue", card.fetch(:header).fetch(:template)
    assert_equal "Ruby 通知", card.fetch(:header).fetch(:title).fetch(:content)
    assert_equal "AAqN31vFchejk", card.fetch(:elements).first.fetch(:text).fetch(:content)
  end

  def test_builds_error_card
    card = FeishuNotifier::Card.custom(text: "Something failed", level: "error")

    assert_equal "red", card.fetch(:header).fetch(:template)
    assert_equal "Error", card.fetch(:header).fetch(:title).fetch(:content)
    assert_equal "Something failed", card.fetch(:elements).first.fetch(:text).fetch(:content)
  end

  def test_rejects_unknown_card_level
    error = assert_raises(ArgumentError) do
      FeishuNotifier::Card.custom(text: "Unknown", level: "warn")
    end

    assert_includes error.message, "Unsupported card level"
  end
end
