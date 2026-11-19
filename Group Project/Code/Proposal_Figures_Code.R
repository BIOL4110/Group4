
# Create a mock dataset of Garden Sunbirds
set.seed(123)

sunbirds <- data.frame(
  sex = rep(c("Female", "Male"), each = 165)
)

# Simulate tail lengths (mm)
sunbirds$tail_length <- ifelse(
  sunbirds$sex == "Female",
  rnorm(165, mean = 43, sd = 3),
  rnorm(165, mean = 52, sd = 4)
)

# Simulate wing lengths (mm)
sunbirds$wing_length <- 38 +
  0.35 * sunbirds$tail_length +
  ifelse(sunbirds$sex == "Male", 3, 0) +
  rnorm(40, mean = 0, sd = 2)

# View the dataset
head(sunbirds)



library(ggplot2)

ggplot(sunbirds, aes(x = tail_length, y = wing_length)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    x = "Tail length (mm)",
    y = "Wing length (mm)",
    caption = "Figure 1. Simulated relationship between tail length and wing length in Garden Sunbirds."
  ) +
  theme_classic()




ggplot(sunbirds_long, aes(x = sex, y = length)) +
  geom_boxplot(fill = "grey", colour = "black") +
  facet_wrap(~ measurement, scales = "free_y") +
  labs(
    x = "Sex",
    y = "Length (mm)",
    caption = "Figure 2. Simulated comparison of tail and wing lengths between male and female Garden Sunbirds."
  ) +
  theme_classic()


