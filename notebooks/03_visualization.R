.libPaths()
library(tidyverse)

df <- read_csv("../data/philly_311_clean.csv")

# Chart 1: Monthly trend in the number of service requests

monthly_trend <- df %>%
  count(month) %>%
  ggplot(aes(x = factor(month), y = n, group = 1)) +
  geom_line(color = "#07294D", linewidth = 1.2) +
  geom_point(color = "#FFC600", size = 3) +
  labs(
    title = "Number of Philly 311 Requests by Month",
    x = "Month",
    y = "Total Requests"
  ) +
  theme_minimal()

ggsave("../visuals/monthly_trend.png", plot = monthly_trend, width = 8, height = 5)
