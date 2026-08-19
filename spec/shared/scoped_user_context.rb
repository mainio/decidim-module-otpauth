# frozen_string_literal: true

shared_context "with scoped user" do
  around do |example|
    original_scopes = Decidim::User.default_scopes

    user.class.class_eval do
      default_scope { where(email: nil) }

      class << self
        alias_method :decidim_find_for_authentication, :find_for_authentication unless method_defined?(:decidim_find_for_authentication)

        def find_for_authentication(warden_conditions)
          unscoped.scoping { decidim_find_for_authentication(warden_conditions) }
        end
      end
    end

    example.run

    Decidim::User.default_scopes = original_scopes

    # Reload the class, just in case
    Decidim.send(:remove_const, :User)
    load "#{Decidim::Core::Engine.root}/app/models/decidim/user.rb"
    Decidim::User.include(Decidim::Adminauth::UserExtensions)
  end
end
