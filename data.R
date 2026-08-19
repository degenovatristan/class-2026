library(jsonlite)

sarasota_latitude <- 27.3364
sarasota_longitude <- -82.5307

# Use the ten most recent complete calendar years.
end_date <- as.Date(paste0(as.integer(format(Sys.Date(), "%Y")) - 1, "-12-31"))
start_date <- as.Date(paste0(as.integer(format(end_date, "%Y")) - 9, "-01-01"))

weather_url <- paste0(
  "https://archive-api.open-meteo.com/v1/archive?",
  "latitude=", sarasota_latitude,
  "&longitude=", sarasota_longitude,
  "&start_date=", start_date,
  "&end_date=", end_date,
  "&daily=precipitation_sum",
  "&precipitation_unit=inch",
  "&timezone=America%2FNew_York"
)

weather_response <- fromJSON(weather_url)

weather_data <- data.frame(
  date = as.Date(weather_response$daily$time),
  rainfall_in = weather_response$daily$precipitation_sum
)

write.csv(weather_data, "sarasota_weather.csv", row.names = FALSE)