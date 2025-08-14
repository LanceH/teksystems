class Wttr
    require "net/http"

    URL = "https://wttr.in/"

    def self.forecast(address)
        # remove leading and trailing white space
        address.strip!

        # this changes remaining whitespace into '+' for use in a url
        # it is not comprehensive to catch everything
        # but should work for things like "New York City"
        address.gsub!(/\s+/, "+")
        wttr_url = URL + address + "?format=j1"

        code = "200"
        cache = true
        body = Rails.cache.fetch("forecast-" + address.downcase, expires_in: 30.minutes) do
            uri = URI.parse(wttr_url)
            res = Net::HTTP.get_response(uri)
            code = res.code
            cache = false
            JSON.parse res.body
        end
        return body, code, cache
    end
end
