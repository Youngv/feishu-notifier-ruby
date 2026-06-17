module FeishuNotifier
  module EnvFile
    module_function

    def load(path)
      return unless File.file?(path)

      File.readlines(path, chomp: true).each do |line|
        stripped = line.strip
        next if stripped.empty? || stripped.start_with?("#")

        key, value = stripped.split("=", 2)
        next if key.nil? || value.nil? || key.empty?

        ENV[key] = unquote(value.strip)
      end
    end

    def unquote(value)
      if (value.start_with?('"') && value.end_with?('"')) ||
         (value.start_with?("'") && value.end_with?("'"))
        value[1...-1]
      else
        value
      end
    end
  end
end
