# frozen_string_literal: true

require_relative "actions"

module Domakase
  module Generators
    module Domain
      class ControllerGenerator < ::Rails::Generators::NamedBase
        include Actions

        source_root File.expand_path("templates", __dir__)

        def create_controller_file
          template("controller.rb.erb", file_path)
        end

        private

        def file_name
          "#{super}_controller"
        end

        def directory_name
          "controllers"
        end
      end
    end
  end
end
