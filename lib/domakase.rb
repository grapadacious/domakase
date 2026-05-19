# frozen_string_literal: true

module Domakase
  class InvalidDomainPath < StandardError; end

  class << self
    def register_all!
      ::Rails.root.join("app/domains").children.each do |entry|
        next unless entry.directory?

        register!(entry.split.last)
      end
    end

    def register!(name)
      path = ::Rails.root.join("app/domains/#{name}")

      raise InvalidDomainPath, path unless Dir.exist?(path)

      domain_module = initialize_module(name)

      register("#{path}/controllers", domain_module)
      register("#{path}/controllers/concerns", domain_module)
      register("#{path}/jobs", domain_module)
      register("#{path}/models", domain_module)
      register("#{path}/models/concerns", domain_module)
    end

    private

    def initialize_module(name)
      name = name.to_s.camelize

      Object.const_set(name, Module.new) unless Object.const_defined?(name)

      name.constantize
    end

    def register(path, namespace)
      ::Rails.autoloaders.main.push_dir(path, namespace:) if Dir.exist?(path)
    end
  end
end

