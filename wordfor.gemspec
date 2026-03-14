lib = File.expand_path("../lib", __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "wordfor/version"

Gem::Specification.new do |gem|
  gem.name = "wordfor"
  gem.version = Wordfor::VERSION
  gem.authors = ["Adam Bachman"]
  gem.email = ["adam.bachman@gmail.com"]
  gem.description = "Find synonyms and antonyms from the command line."
  gem.summary = "A thesaurus for your command line."
  gem.homepage = "http://github.com/abachman/wordfor"

  gem.files = `git ls-files`.split($/)
  gem.executables = gem.files.grep(%r{^bin/}).map { |f| File.basename(f) }
  gem.require_paths = ["lib"]

  gem.add_dependency "logger", "~> 1.7"
  gem.add_dependency "mittens"
  gem.add_dependency "rainbow", "~> 3.1"
  gem.add_dependency "wordnet", "~> 1.2"
  gem.add_dependency "wordnet-defaultdb"

  gem.add_development_dependency "bundler", "~> 2.6"
  gem.add_development_dependency "rake", "~> 13.0"
  gem.add_development_dependency "standard", "~> 1.54"

  gem.required_ruby_version = ">= 2.5"
end
