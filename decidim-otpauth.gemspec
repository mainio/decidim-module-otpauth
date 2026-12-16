# frozen_string_literal: true

$LOAD_PATH.push File.expand_path("lib", __dir__)

require "decidim/otpauth/version"

Gem::Specification.new do |s|
  s.name = "decidim-otpauth"
  s.version = Decidim::Otpauth.version
  s.authors = ["Antti Hukkanen"]
  s.email = ["antti.hukkanen@mainiotech.fi"]
  s.required_ruby_version = "~> 3.0"
  s.metadata = { "rubygems_mfa_required" => "true" }

  s.summary = "A decidim module to add OTP login codes for users."
  s.description = "Hardened access for Decidim."
  s.homepage = "https://github.com/decidim/decidim-module-otpauth"
  s.license = "AGPL-3.0"

  s.files = Dir[
    "{app,config,db,lib}/**/*",
    "LICENSE-AGPLv3.txt",
    "Rakefile",
    "README.md"
  ]

  s.add_dependency "decidim-core", Decidim::Otpauth.decidim_version
  s.add_dependency "rotp", "~> 6.3"
end
