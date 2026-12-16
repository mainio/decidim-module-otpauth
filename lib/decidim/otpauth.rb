# frozen_string_literal: true

require "decidim/otpauth/version"
require "decidim/otpauth/devise"
require "decidim/otpauth/routes"
require "decidim/otpauth/engine"

module Decidim
  # This namespace holds the logic of the module.
  module Otpauth
    TRUE_VALUES = %w(1 true yes).freeze

    mattr_accessor :admins_only, default: TRUE_VALUES.include?(ENV.fetch("DECIDIM_OTPAUTH_ADMINS_ONLY", nil))
  end
end
