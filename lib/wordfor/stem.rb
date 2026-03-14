require "mittens"

module Wordfor
  class Stem
    class << self
      def stem(word)
        @stemmer ||= Mittens::Stemmer.new
        @stemmer.stem(word)
      end
    end
  end
end
