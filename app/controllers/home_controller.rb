class HomeController < ApplicationController
  def index
    require 'json'
    require 'net/http'
    require 'uri'

    @api_key = ENV['CMC_PRO_API_KEY']

    if @api_key.nil?
      raise "Configure a variável de ambiente CMC_PRO_API_KEY"
    end

    api_params = {
      'CMC_PRO_API_KEY' => @api_key,
      'start' => '1',
      'limit' => '5000',
      'convert' => 'USD'
    }

    @url = "https://pro-api.coinmarketcap.com/v1/cryptocurrency/listings/latest?#{URI.encode_www_form(api_params)}"
    @uri = URI(@url)
    @response = Net::HTTP.get(@uri)
    @coins = JSON.parse(@response)

    @my_coins = ["BTC", "XRP", "ADA", "XLM", "STEEM"]
  end

  def lookup
    require 'json'
    require 'net/http'
    require 'uri'

    # If the form was submitted via POST, use PRG: redirect to GET with the param
    if request.post?
      sym = params[:sym].to_s.strip
      if sym == ""
        redirect_to home_lookup_path(sym: nil) and return
      else
        redirect_to home_lookup_path(sym: sym.upcase) and return
      end
    end

    @api_key = ENV['CMC_PRO_API_KEY']

    if @api_key.nil?
      raise "Configure a variável de ambiente CMC_PRO_API_KEY"
    end

    api_params = {
      'CMC_PRO_API_KEY' => @api_key,
      'start' => '1',
      'limit' => '5000',
      'convert' => 'USD'
    }

    @url = "https://pro-api.coinmarketcap.com/v1/cryptocurrency/listings/latest?#{URI.encode_www_form(api_params)}"
    @uri = URI(@url)
    @response = Net::HTTP.get(@uri)
    parsed = JSON.parse(@response)
    # The API returns a hash like {"status": ..., "data": [...]}
    # we only need the `data` array to iterate in the view
    @lookup_coin = parsed.is_a?(Hash) && parsed.key?('data') ? parsed['data'] : parsed

    @symbol = params[:sym]

    if @symbol
      @symbol = @symbol.upcase
    end

    if @symbol == "" || @symbol.nil?
      @symbol = "Hey you forgot to enter a currency!"
    end
  end
end
