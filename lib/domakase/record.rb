# frozen_string_literal: true

module Domakase
  # Configure domain models to follow domain-namespaced table naming conventions.
  #
  # Given a domain model with the path <tt>app/domains/staff/models/user.rb</tt>, the table name will be <tt>staff_users</tt>.
  #
  # This also extends to nested models. So if you have a domain model with the path <tt>app/domains/staff/models/user/session.rb</tt>,
  # the table name will be <tt>staff_user_sessions</tt>.
  #
  # If you would like to provide a custom name for your table instead, you can set your own table name
  # in the domain definition like you normally would.
  class Record < ActiveRecord::Base
    self.abstract_class = true

    def self.table_name
      @table_name || model_name.plural
    end

    def self.table_name=(table_name)
      @table_name = table_name
    end
  end
end
