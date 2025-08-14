# ABOUT

This is a weather app to show forecast data based on address.

It uses wttr.in as a source for weather data.

# Considerations

* sqlite for caching
* Bootstrap (via CDN) for basic formatting
* Rubocop linting
* Rspec tests

# Wttr

This is an online api that queries by address, any of the below should work but it limited to the capabilities of wttr.in

* zip code
* ip address - the first visit guesses your weather based on your ip -- may have weird results if you are behind a VPN - enter this like "@197.168.0.1"
* city
* airport code (DFW, ORD)
* geographical location "Big Ben"

# Install

```
git clone git@github.com:LanceH/teksystems.git
cd teksystems
bundle
rails db:create
rails db:migrate

# set up caching
bin/rails solid_cache:install:migrations
bin/rails db:migrate
bin/rails dev:cache   # this toggles caching on/off
```

# Testing

`rspec`

# Database

The database uses sqlite to reduce any dependencies

# Caching

This application makes use Rails 7.1+ solid_cache.

* default expiry set to 30 minutes
* caching should be case insensitive -- Houston should cache for Houston and vice versa
