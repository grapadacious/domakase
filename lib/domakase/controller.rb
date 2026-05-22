# frozen_string_literal: true

module Domakase
  # Inherit from this controller to include the domain's views directory in the view path.
  #
  # Given a domain <tt>foo</tt> and a domain controller <tt>foo/controller/bar_controller</tt> that extends this
  # class, Rails will first look for views and layouts for the <tt>Foo::BarController</tt> in <tt>foo/views</tt>.
  class Controller < ::ActionController::Base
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
