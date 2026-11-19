library(tidyverse)
library(lubridate)
library(palmerpenguins)
library(nycflights13)

glimpse(penguins)
class(penguins$species)
levels(penguins$species)
nlevels(penguins$species)

penguins %>% 
  count(species)

three_birds <- penguins$species[c(1, 160, 300)]
three_birds

typeof(three_birds)
as.integer(three_birds)

size_obs <- c("medium", "small", "large", "small", "medium")
factor(size_obs)

size_fct <- factor(size_obs, levels = c("small", "medium", "large"))
size_fct

as.integer(size_fct)

penguins %>% 
  ggplot(aes(x = species)) +
  geom_bar()

penguins %>% 
  mutate(species = fct_infreq(species)) %>% 
  ggplot(aes(x = species)) +
  geom_bar()

penguins %>% 
  mutate(species = fct_rev(fct_infreq(species))) %>% 
  ggplot(aes(x = species)) +
  geom_bar()

penguins %>% 
  filter(!is.na(bill_length_mm)) %>% 
  mutate(species = fct_reorder(species, bill_length_mm, .fun = median)) %>% 
  ggplot(aes(x = species, y = bill_length_mm)) +
  geom_boxplot()

penguins %>% 
  mutate(species = fct_relevel(species, "Gentoo")) %>% 
  pull(species) %>% 
  levels()


## Make boxplots of body_mass_g for each island, with the islands
## ordered from lightest to heaviest median body mass.
## Bonus: put the heaviest island on the LEFT.

penguins %>% 
  filter(!is.na(body_mass_g)) %>% 
  mutate(island = fct_reorder(island, body_mass_g, .fun = median, .desc = TRUE)) %>% 
  ggplot(aes(x = island, y = body_mass_g)) +
  geom_boxplot()

#Unused levels
#when using filter() the rows are gone but the Level is NOT
no_gentoo <- penguins %>% 
  filter(species != "Gentoo")
no_gentoo %>%  count(species)

nlevels(no_gentoo$species)

no_gentoo %>% 
  ggplot(aes(x = species)) +
  geom_bar() +
  scale_x_discrete(drop = FALSE)

no_gentoo <- no_gentoo %>% 
  mutate(species = fct_drop(species))
levels(no_gentoo$species)

penguins %>% 
  mutate(species = fct_expand(species, "Emperor", "King")) %>% 
  ggplot(aes(x = species)) +
  geom_bar() +
  scale_x_discrete(drop = FALSE)


#Missing values are NOT a level
penguins %>% count(sex)
levels(penguins$sex)


### NYC Flights - DATES AND TIMES

today()
now()

class(today())
class(now())

d_chr <- "Oct 1 2013"
class(d_chr)

d_chr + 1

mdy("Oct 1 2013")
mdy("October 1st, 2013")
dmy("1/10/2013")
date <- ymd("2013-10-01")

d <- mdy("Oct 1 2013")
d + 1

mdy("01/10/2013")
dmy("01/10/2013")

ymd_hm("2013-10-01 09:00")
sched <- ymd_hm("2013-10-01 09:00", tz = "America/New_York")
sched

with_tz(sched, "America/Vancouver")
date <- ymd
with_tz(sched, "Antartica/Palmer")

sched == with_tz(sched, "Antarctica/Palmer")

force_tz(sched, "Antarctica/Palmer")
sched == force_tz(sched, "Antarctica/Palmer")

flights_demo <- flights %>% 
  select(date, hour, minute,
         sched_dep_time, dep_time, dep_delay, carrier, flight)
head(flights_demo)

flights %>% 
  mutate(date = paste(year, month, day)) %>% 
  select(date, everything() %>%  View())
