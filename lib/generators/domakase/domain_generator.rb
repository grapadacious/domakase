# frozen_string_literal: true

module Domakase
  module Generators
    class DomainGenerator < ::Rails::Generators::NamedBase
      def create_domain_files
        create_file ::Rails.root.join("app/domains/#{file_name}/controllers/concerns/.keep"), ""
        create_file ::Rails.root.join("app/domains/#{file_name}/models/concerns/.keep"), ""
      end
    end
  end
end
