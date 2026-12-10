### SUNBIRD PROJECT - SUBSETTING DATA + Q1 ANALYSES
library(readxl)
library(dplyr)
library(ggplot2)
library(smatr)
library(tidyverse)
library(car)

#set working directory
setwd("C:/Group4/Wing and Tail Association in Garden Sunbirds/Data")

### SUBSETTING - from AVONET

# Convert Excel file to CSV
AVONET_database <- read_excel("AVONET_database.xlsx", na = c("", "NA"))
write.csv(AVONET_database, "AVONET_database.csv", row.names = FALSE)
AVONET_database.csv <- read.csv("AVONET_database.csv")

#AVONET -> AVONET only sunbird #338 total using the ID for sunbirds
sunbird_raw <- AVONET_database.csv %>%
  filter(Avibase.ID == "AVIBASE-CBE7EC40")
write.csv(sunbird_raw, "sunbird_raw.csv", row.names = FALSE)

#reading excel doc, recognize NA and "" as missing values
sunbird_raw <- read.csv("sunbird_raw.csv", na = c("", "NA"))
#Raw Data - 338 birds total
nrow(sunbird_raw) 

#filter out unsexed birds and birds not in Indonesia
sunbird <- sunbird_raw %>% 
  mutate(excel_row = row_number() + 1) %>% 
  filter(Country_WRI == "Indonesia", Sex %in% c("M", "F")) %>% 
  transmute(excel_row,
            sex = factor(Sex),
            age = factor(Age, levels = c(0,1), labels = c("adult", "juvenile")),
            wing = as.numeric(Wing.Length),
            tail = as.numeric(Tail.Length))

#checking sunbird subset data - 323 birds
nrow(sunbird)
#counting how many NA values in wing and tail lengths - important as have to filter out
colSums(is.na(sunbird[, c("wing", "tail")]))

write.csv(sunbird,"sunbird.csv", row.names = FALSE)
###Q1 Subsetting
#taking the logs of wing and tail - builds q1_adults

q1 <- sunbird %>%
  filter(!is.na(wing), !is.na(tail)) %>%
  mutate(log_wing = log(wing), log_tail = log(tail))
nrow(q1)  #231 birds
#filtering adults from q1 - Use for RQ1 MAIN ANALYSIS
q1_adults <- filter(q1, age == "adult")
nrow(q1_adults) #213 birds

###Q2 Subsetting
#remove NA values from wing - use for RQ2 Wing ANOVA
q2_wing <- filter(sunbird, !is.na(wing))
#remove NA values from tail - use for RQ2 Tail ANOVA
q2_tail <- filter(sunbird, !is.na(tail))

#saving the clean subset
write.csv(sunbird, "sunbird_subset.csv", row.names = FALSE, na = "")

##SMA CODE - Q1 - tail scaling with wing
#overall slope, testing slope = 1 (isometry)
sma_all <- sma(log_tail ~ log_wing, data = q1_adults, slope.test = 1)
summary(sma_all)
sma_all

#SMA for sex scaling - do slopes differ between sexes?
sma_sex <- sma(log_tail ~ log_wing * sex, data = q1_adults)
summary(sma_sex)
sma_sex

#checks elevation - looks at y-intercept
sma_sex_elev <- sma(log_tail ~ log_wing + sex, data = q1_adults)
summary(sma_sex_elev)
sma_sex_elev

#ANCOVA
#do slopes differ between sexes?
m1 <- lm(log_tail ~ log_wing * sex, data = q1_adults)
anova(m1)

#does elevation differ?
m2 <- lm(log_tail ~ log_wing + sex, data = q1_adults)
anova(m2)
cooks.distance(m2)[190]

#check assumptions on m2
#producing 4 diagnostic plots to screen the 2nd ANCOVA
par(mfrow = c(2,2)); plot(m2)
#assumptions testing
shapiro.test(resid(m2))
leveneTest(log_tail ~ sex, data = q1_adults)

###Q1 Figures
library(ggplot2)
library(patchwork)

# Checks
table(q1_adults$sex, useNA = "ifany")   #F(85) + M(128)
range(exp(q1_adults$log_wing))          # wing range (49-59)
range(exp(q1_adults$log_tail))          # tail range (29-40)

wing_breaks <- seq(48, 60, by = 2)      # tick labels in mm (ticks outside the data are dropped)
tail_breaks <- seq(30, 40, by = 2)

#Figure 1: all adults
cen_x <- mean(q1_adults$log_wing)
cen_y <- mean(q1_adults$log_tail)

lines_df <- data.frame(
  intercept = c(-2.866067, cen_y - cen_x),
  slope     = c(1.616225, 1))
anyNA(lines_df)   # testing if any NA 

equation <- paste0(
  "y = ", round(lines_df$slope[1], 3),
  "x + ", round(lines_df$intercept[1], 3)
)

fig1 <- ggplot(q1_adults, aes(log_wing, log_tail)) +
  geom_point(size = 2.2, alpha = 0.6, colour = "#0072B2",
             position = position_jitter(width = 0.004, height = 0.006, seed = 1)) +
  geom_abline(data = lines_df,
              aes(intercept = intercept, slope = slope),
              linewidth = 0.9) +
  scale_x_continuous(breaks = log(wing_breaks), labels = wing_breaks) +
  scale_y_continuous(breaks = log(tail_breaks), labels = tail_breaks) +
  annotate("text", x = Inf, y = -Inf, label = equation,
           hjust = 1.1, vjust = -1, size = 3.5) +
  labs(title = "Tail length vs Wing length in Adult Garden Sunbirds",
       x = "log(Wing [mm])", y = "log(Tail [mm])") +
  theme_classic(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 12, hjust = 0.5),
        plot.title.position = "plot")

fig1
ggsave("fig1_tail_wing.png", fig1, width = 6.5, height = 4.8, units = "in", dpi = 600)
ggsave("fig1_tail_wing.pdf", fig1, width = 6.5, height = 4.8, units = "in")

#Figure 2 - sex scaling, all adults
xr <- range(q1_adults$log_wing) + c(-0.01, 0.01)
yr <- range(q1_adults$log_tail) + c(-0.015, 0.015)

make_panel <- function(sx, panel_title, point_colour, fit_int, fit_slope) {
  
  dat <- q1_adults[q1_adults$sex == sx, ]
  
  iso_int <- mean(dat$log_tail) - mean(dat$log_wing)
  
  ggplot(dat, aes(log_wing, log_tail)) +
    geom_point(size = 2.2, alpha = 0.6, colour = point_colour,
               position = position_jitter(width = 0.004, height = 0.006, seed = 1)) +
    geom_abline(intercept = fit_int, slope = fit_slope, linewidth = 0.9) +
    geom_abline(intercept = iso_int, slope = 1, linetype = "dashed", linewidth = 0.9) +
    scale_x_continuous(breaks = log(seq(50, 60, by = 2)), labels = seq(50, 60, by = 2)) +
    scale_y_continuous(breaks = log(seq(30, 40, by = 2)), labels = seq(30, 40, by = 2)) +
    annotate("text", x = Inf, y = -Inf,
             label = paste0("y = ", round(fit_slope, 3), "x + ", round(fit_int, 3)),
             hjust = 1.1, vjust = -1, size = 3) +
    coord_cartesian(xlim = xr, ylim = yr) +
    labs(title = panel_title,
         x = "log(Wing [mm])", y = "log(Tail [mm])") +
    theme_classic(base_size = 11) +
    theme(plot.title = element_text(face = "bold", size = 11))
}

panel_a <- make_panel("F", "Females (n = 85)", "#D55E00", -2.643987, 1.561484)

panel_b <- make_panel("M", "Males (n = 128)", "#0072B2", -3.010007, 1.651680)

fig2 <- (panel_a + panel_b) +
  plot_annotation(
    title = "Tail length vs Wing length in Female and Male Adult Garden Sunbirds",
    tag_levels = "A",
    theme = theme(plot.title = element_text(face = "bold", size = 12, hjust = 0.5))
  ) &
  theme(plot.tag = element_text(face = "bold", size = 14))

fig2
ggsave("fig2_tail_wing_by_sex.png", fig2, width = 6.5, height = 4.4, units = "in", dpi = 600)
ggsave("fig2_tail_wing_by_sex.pdf", fig2, width = 6.5, height = 4.4, units = "in")

