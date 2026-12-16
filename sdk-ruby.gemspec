# frozen_string_literal: true

require_relative "lib/lingodotdev/version"

Gem::Specification.new do |spec|
  spec.name = "lingodotdev"
  spec.version = LingoDotDev::VERSION
  spec.authors = ["David Turnbull"]
  spec.email = ["david@lingo.dev"]

  spec.summary = "Ruby SDK for Lingo.dev"
  spec.description = "Ruby SDK for integrating with the Lingo.dev localization and translation engine API."
  spec.post_install_message = "The lingodotdev gem is deprecated and no longer maintained; it calls the V1 API, which stops on 29 January 2027. Use the V2 jobs API instead: https://lingo.dev/en/docs/api/jobs"
  spec.homepage = "https://github.com/lingodotdev/sdk-ruby"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/lingodotdev/sdk-ruby"

  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile examples/])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "json", "~> 2.0"
  spec.add_dependency "nokogiri", "~> 1.0"

  spec.add_development_dependency "rspec", "~> 3.13"
  spec.add_development_dependency "dotenv", "~> 3.0"
end
