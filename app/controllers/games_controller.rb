require 'open-uri'

class GamesController < ApplicationController
  VOWELS = ['A', 'E', 'I', 'O', 'U']

  def new
    # alphabet = ('a'..'z').to_a
    # @letters = alphabet.sample(10)
    @letters = Array.new(5) { VOWELS.sample }
    @letters += Array.new(5) { (('A'..'Z').to_a - VOWELS).sample }
    @letters.shuffle!
    @score = params[:score] ? params[:score] : 0
  end

  def score
    @letters = params[:letters]
    @word = params[:word].upcase
    @score = params[:score].to_i

    response = URI.open("https://dictionary.lewagon.com/#{@word}")
    json = JSON.parse(response.read)

    can_build = @word.chars.all? { |char| @letters.include?(char) }

    if !can_build
      @result = "Sorry but #{@word} can't be built out of #{@letters}"
    elsif can_build && !json["found"]
      @result = "Sorry but #{@word} doesn't seem to be a valid English word"
    else
      @result = "Congratulations! #{@word} is a valid English word"
      @score += @word.length
    end
  end
end
