# frozen_string_literal: true

module Domakase
  module Generators
    module Domain
      module Actions
        private

        def module_namespacing(&block)
          *modules, _ = @name.split(":").map(&:camelize)

          content = modules.reverse.reduce(capture(&block)) do |content, m|
            "module #{m}\n#{indent(content).chomp}\nend"
          end

          concat(content)
        end

        def class_name
          "#{file_name.camelize}"
        end

        def folder_name
          ""
        end

        def file_name
          @name.split(":").last
        end

        def file_path
          domain_name, *submodules, _ = @name.split(":")

          subpath = [folder_name, *submodules, "#{file_name}.rb"].compact_blank.join("/")

          Rails.root.join("app/domains/#{domain_name}/#{subpath}")
        end

        def spec_path
          domain_name, *submodules, _ = @name.split(":")

          subpath = [folder_name, *submodules, "#{file_name}_spec.rb"].compact_blank.join("/")

          Rails.root.join("spec/domains/#{domain_name}/#{subpath}")
        end
      end
    end
  end
end
