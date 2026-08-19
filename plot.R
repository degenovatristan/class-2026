library(ggplot2)

weather_data <- read.csv("sarasota_weather.csv")
weather_data$date <- as.Date(weather_data$date)

annual_rainfall <- aggregate(
  rainfall_in ~ format(date, "%Y"),
  data = weather_data,
  FUN = sum,
  na.rm = TRUE
)
names(annual_rainfall)[1] <- "year"
annual_rainfall$year <- as.integer(annual_rainfall$year)

weather_plot <- ggplot(annual_rainfall, aes(x = year, y = rainfall_in)) +
  geom_col(fill = "#1B9E77", width = 0.75) +
  geom_text(
    aes(label = sprintf("%.1f", rainfall_in)),
    vjust = -0.4,
    color = "#24524A",
    size = 3.5
  ) +
  scale_x_continuous(breaks = annual_rainfall$year) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1))) +
  labs(
    title = "Sarasota's Rainfall History",
    subtitle = "Total rainfall for the ten most recent complete calendar years",
    x = "Year",
    y = "Rainfall (inches)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 17),
    plot.subtitle = element_text(color = "#555555"),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank()
  )

ggsave(
  "sarasota_weather.png",
  plot = weather_plot,
  width = 10,
  height = 7,
  dpi = 300
)