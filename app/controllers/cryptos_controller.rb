class CryptosController < ApplicationController
  before_action :set_crypto, only: %i[ show edit update destroy ]
  before_action :authenticate_user!
  before_action :correct_user, only: %i[ show edit update destroy ]

  # GET /cryptos or /cryptos.json
  def index
    @cryptos = Crypto.all
    require 'net/http'
    require 'json'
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
    @lookup_crypto = parsed.is_a?(Hash) && parsed.key?('data') ? parsed['data'] : parsed
  end

  # GET /cryptos/1 or /cryptos/1.json
  def show
  end

  # GET /cryptos/new
  def new
    @crypto = Crypto.new
  end

  # GET /cryptos/1/edit
  def edit
  end

  # POST /cryptos or /cryptos.json
  def create
    @crypto = Crypto.new(crypto_params)

    respond_to do |format|
      if @crypto.save
        format.html { redirect_to @crypto, notice: "Crypto was successfully created." }
        format.json { render :show, status: :created, location: @crypto }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @crypto.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /cryptos/1 or /cryptos/1.json
  def update
    respond_to do |format|
      if @crypto.update(crypto_params)
        format.html { redirect_to @crypto, notice: "Crypto was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @crypto }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @crypto.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /cryptos/1 or /cryptos/1.json
  def destroy
    @crypto.destroy!

    respond_to do |format|
      format.html { redirect_to cryptos_path, notice: "Crypto was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_crypto
    @crypto = Crypto.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def crypto_params
    params.expect(crypto: [:symbol, :user_id, :cost_per, :amount_owned])
  end

  def correct_user
    @correct = current_user.cryptos.find_by(id: params[:id])
    redirect_to cryptos_path, notice: "Not authorized to edit this entry" if @correct.nil?
  end
end
