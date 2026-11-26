### Import Subset Sunbird Data ###

sunbird <- read.csv("sunbird_subset.csv")

### Load Library 
library(dplyr)
library(ggplot2)
library(car)
library(emmeans)

### Set categorical predictors
sunbird$sex <- factor(sunbird$sex, levels = c("M", "F"))
sunbird$age <- factor(sunbird$age, levels = c("adult", "juvenile"))

### Set contrasts
contrasts(sunbird$sex) <- contr.sum(2)
contrasts(sunbird$age) <- contr.sum(2)

### Run Two-Way Anova
TailModel <- aov(tail ~ sex * age, data = sunbird)

Anova(TailModel, type = 3) # Tail Model
TailModel

WingModel <- aov(wing ~ sex * age, data = sunbird)
Anova(WingModel, type = 3) # Wing Model
WingModel

### Check Normality Assumptions
shapiro.test(residuals(TailModel))
shapiro.test(residuals(WingModel))

### Plot Normality of Residuals
par(mfrow = c(1, 2))
qqnorm(residuals(TailModel), main = "Tail length")
qqline(residuals(TailModel), col = "red")

qqnorm(residuals(WingModel), main = "Wing Length")
qqline(residuals(WingModel), col = "red")

### Check Equal Variance
leveneTest(tail ~ sex * age, data = sunbird)
leveneTest(wing ~ sex * age, data = sunbird)

### Plot Equal Variances
plot(TailModel, which = 1)

plot(WingModel, which = 1)

### Plot Models
par(mfrow = c(1,1))

# Tail Plot
ggplot(sunbird, aes(x = sex, y = tail, fill = age)) +
  geom_boxplot() +
  xlab("Sex") +
  ylab("Tail Length") +
  scale_x_discrete(labels = c("M" = "Male", "F" = "Female")) +
  labs(fill = "Age Group") +
  scale_fill_discrete(labels = c("adult" = "Adults", "juvenile" = "Juvenile"))

# Wing Plot
ggplot(sunbird, aes(x = sex, y = wing, fill = age)) +
  geom_boxplot() +
  xlab("Sex") +
  ylab("Wing Length") +
  scale_x_discrete(labels = c("M" = "Male", "F" = "Female")) +
  labs(fill = "Age Group") +
  scale_fill_discrete(labels = c("adult" = "Adults", "juvenile" = "Juvenile"))

> # Tail length 95% CI
> tail_means <- emmeans(TailModel, ~ sex * age)
> summary(tail_means, infer = c(TRUE, TRUE))
 sex age      emmean    SE  df lower.CL upper.CL t.ratio p.value
 M   adult      35.2 0.206 227     34.8     35.6 171.088 <0.0001
 F   adult      35.4 0.253 227     34.9     35.9 140.253 <0.0001
 M   juvenile   35.6 0.736 227     34.2     37.1  48.422 <0.0001
 F   juvenile   34.6 0.823 227     32.9     36.2  41.989 <0.0001

Confidence level used: 0.95 

> # Wing length 95% CI
> wing_means <- emmeans(WingModel, ~ sex * age)
> summary(wing_means, infer = c(TRUE, TRUE))
 sex age      emmean    SE  df lower.CL upper.CL t.ratio p.value
 M   adult      53.6 0.166 309     53.2     53.9 323.486 <0.0001
 F   adult      53.2 0.210 309     52.8     53.6 253.124 <0.0001
 M   juvenile   52.9 0.614 309     51.7     54.1  86.133 <0.0001
 F   juvenile   52.5 0.701 309     51.2     53.9  75.011 <0.0001

Confidence level used: 0.95 





