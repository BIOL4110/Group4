library(dplyr)
library(ggplot2)


# Standardized Major Axis Regression (closed form)
sunbird <- read.csv("Group Project/Data/sunbird_subset.csv")
no_na <- !is.na(sunbird$tail) & !is.na(sunbird$wing) & sunbird$tail > 0 & sunbird$wing > 0
sunbird_clean <- sunbird[no_na, ]

x <- log(sunbird_clean$tail); y <- log(sunbird_clean$wing)
r <- cor(x, y); b1 <- sign(r) * sd(y) / sd(x)
b0 <- mean(y) - b1 * mean(x)
cat(sprintf("SMA slope = %.4f, intercept = %.4f, r2 = %.4f\n", b1, b0, r^2))
# F-based 95% slope CI 
n <- length(x); B <- qf(0.975, 1, n - 2) * (1 - r^2) / (n - 2)
cat(sprintf("95%% CI = [%.4f, %.4f]\n", b1*(sqrt(B+1)-sqrt(B)), b1*(sqrt(B+1)+sqrt(B))))
