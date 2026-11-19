penguins <- read.csv("C:/Users/Jessi/OneDrive/Desktop/jessiemello-BIOL4150/data/penguins.csv")
#fitting a linear model - bill depth on bill length
penguin_lm <- lm(bill_depth_mm ~ bill_length_mm, data = penguins)
penguin_lm
#returns intercept and the slope of bill length
tidy(penguin_lm)
#returns 1 row tibble summarizing the model
glance(penguin_lm)
#adds model predictions .fitted and .resid as new columns
augment(penguin_lm) |>
  select(bill_depth_mm, bill_length_mm, .fitted, .resid) |>
  print(n = 5)
#plot residuals to check model assumptions
augment(penguin_lm) |>
  ggplot(aes(x = .fitted, y = .resid)) + geom_point(na.rm = TRUE) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(x = "Fitted values", y = "Residuals") +
  theme_minimal()
#predict 
augment(penguin_lm, newdata = tibble(bill_length_mm = c(180, 200, 220)))

predict(penguin_lm, newdata = tibble(bill_length_mm = c(180, 200, 220)))
