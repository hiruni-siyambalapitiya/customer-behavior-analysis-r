library(tidyverse)

customer_data <- read.csv("data/customer_data.csv")

# Customers per segment
table(customer_data$customer_segment)

# Average spend per segment
aggregate(total_spend ~ customer_segment,
          data = customer_data,
          mean)

# Average purchase frequency
aggregate(purchase_frequency ~ customer_segment,
          data = customer_data,
          mean)


