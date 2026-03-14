if /1.8/.match?(RUBY_VERSION)
  class Dir
    class << self
      def home user
        ENV["HOME"] || raise("set your $HOME environment variable or upgrade to Ruby 1.9+ :(")
      end
    end
  end
end
