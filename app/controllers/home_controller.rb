class HomeController < ApplicationController
  def index
    require 'json'
    require 'net/http'
    require 'uri'

    @api_key = ENV['CMC_PRO_API_KEY']

    if @api_key.nil?
      raise "Configure a variável de ambiente CMC_PRO_API_KEY"
    end

    params = {
      'CMC_PRO_API_KEY' => @api_key,
      'start' => '1',
      'limit' => '5000',
      'convert' => 'USD'
    }

    @url = "https://pro-api.coinmarketcap.com/v1/cryptocurrency/listings/latest?#{URI.encode_www_form(params)}"
    @uri = URI(@url)
    @response = Net::HTTP.get(@uri)
    @coins = JSON.parse(@response)

    @my_coins = ["BTC", "XRP", "ADA", "XLM", "STEEM"]
  end

  def lookup
    @symbol = params[:sym]

    if @symbol
      @symbol = @symbol.upcase
    end

    if @symbol == ""
      @symbol = "Hey you forgot to enter a currency!"
    end
  end
end
