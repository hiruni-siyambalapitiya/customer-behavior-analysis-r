library(tidyverse)

customer_data <- read.csv("data/customer_data.csv")

# Spend by segment
ggplot(customer_data, aes(customer_segment, total_spend, fill = customer_segment)) +
  geom_boxplot() +
  theme_minimal() +
  labs(
    title = "Customer Spending by Segment",
    x = "Customer Segment",
    y = "Total Spend"
  )

# Age vs Spend
ggplot(customer_data, aes(age, total_spend)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal() +
  labs(
    title = "Age vs Total Spending",
    x = "Age",
    y = "Total Spend"
  )
avg_freq <- aggregate(
  purchase_frequency ~ customer_segment,
  data = customer_data,
  mean
)



barplot(
  avg_freq$purchase_frequency,
  names.arg = avg_freq$customer_segment,
  col = "steelblue",
  main = "Average Purchase Frequency by Customer Segment",
  xlab = "Customer Segment",
  ylab = "Average Purchase Frequency"
)

library(ggplot2)

ggplot(avg_freq, aes(x = customer_segment, y = purchase_frequency)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Average Purchase Frequency by Customer Segment",
    x = "Customer Segment",
    y = "Average Purchase Frequency"
  ) +
  theme_minimal()
total_spend_seg <- aggregate(total_spend ~ customer_segment,
                             data = customer_data,
                             sum)

barplot(total_spend_seg$total_spend,
        names.arg = total_spend_seg$customer_segment,
        col = "orange",
        main = "Total Revenue by Customer Segment",
        xlab = "Customer Segment",
        ylab = "Total Revenue")



