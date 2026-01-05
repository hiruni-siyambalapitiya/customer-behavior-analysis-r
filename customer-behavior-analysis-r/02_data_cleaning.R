library(tidyverse)

customer_data <- read.csv("data/customer_data.csv")

customer_data$gender <- as.factor(customer_data$gender)
customer_data$region <- as.factor(customer_data$region)
customer_data$customer_segment <- as.factor(customer_data$customer_segment)

summary(customer_data)
