class WeatherController < ApplicationController
    before_action :set_weather
    def show
    end

    private
    def set_weather
        address = params[:address]
        @original_address = address.clone
        if !params[:address]
            @ip_guess = "Guessed based on your request IP of #{request.remote_ip}"
            address = "@#{request.remote_ip}" # fall back on client's ip to look up weather -- can have weird results based on proxies
        end
        @weather, @code, @cache = Wttr.forecast(address)
    end
end
