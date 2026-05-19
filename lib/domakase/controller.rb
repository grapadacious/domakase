# frozen_string_literal: true

module Domakase
  class Controller < ActionController::Base
    prepend_before_action do
      lookup_context.prefixes.prepend(controller_name.underscore)
    end

    prepend_before_action do
      domain, *module_path, _ = controller_path.split("/")
      prepend_view_path ::Rails.root.join("app", "domains", domain, "views")
      prepend_view_path ::Rails.root.join("app", "domains", domain, "views", module_path.join("/"))
    end
  end
end
