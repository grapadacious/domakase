# frozen_string_literal: true

# frozen_string_literal: true

require_relative "actions"

module Domakase
  module Generators
    module Domain
      class ModelGenerator < ::Rails::Generators::NamedBase
        include Actions

        source_root File.expand_path("templates", __dir__)

        def create_model_file
          template("model.rb.erb", file_path)
        end

        def create_migration_file
          *prefixes, model_name = name.split(":")

          generate(:migration, "create_#{[*prefixes, model_name.pluralize].join("_")}", inline: true)
        end

        private

        def directory_name
          "models"
        end
      end
    end
  end
end

