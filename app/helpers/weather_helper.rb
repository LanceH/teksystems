module WeatherHelper
    def todays_low
        @weather["weather"].first["mintempF"]
    end

    def todays_high
        @weather["weather"].first["maxtempF"]
    end

    def current_temp
        @weather["current_condition"].first["temp_F"]
    end

    def observation_time
        @weather["current_condition"].first["observation_time"]
    end

    def location
        @weather["nearest_area"].first["areaName"].first["value"]
    end

    def time_helper(time)
        {
            "0" => "midnight",
            "300" => "3am",
            "600" => "3am",
            "900" => "3am",
            "1200" => "noon",
            "1500" => "3pm",
            "1800" => "6pm",
            "2100" => "9pm"
        }[time]
    end
end
