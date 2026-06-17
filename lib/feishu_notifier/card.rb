module FeishuNotifier
  module Card
    LEVELS = {
      "info" => {
        title: "Info",
        template: "blue"
      },
      "debug" => {
        title: "Debug",
        template: "grey"
      },
      "error" => {
        title: "Error",
        template: "red"
      }
    }.freeze

    module_function

    def by_id(card_id)
      {
        type: "card",
        data: {
          card_id: card_id
        }
      }
    end

    def template(template_id, variables: {})
      {
        type: "template",
        data: {
          template_id: template_id,
          template_variable: variables
        }
      }
    end

    def custom(title: nil, text:, level: "info")
      style = LEVELS.fetch(level) do
        raise ArgumentError, "Unsupported card level: #{level}. Expected one of: #{LEVELS.keys.join(", ")}"
      end

      {
        config: {
          wide_screen_mode: true
        },
        header: {
          template: style.fetch(:template),
          title: {
            tag: "plain_text",
            content: title.to_s.empty? ? style.fetch(:title) : title
          }
        },
        elements: [
          {
            tag: "div",
            text: {
              tag: "lark_md",
              content: text
            }
          }
        ]
      }
    end

    def simple(title:, text:)
      custom(title: title, text: text, level: "info")
    end
  end
end
