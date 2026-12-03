# body mass of penguins by species
library(readr)
library(ggplot2)

# read the data
penguins <- read_csv("data/penguins.csv")

# mean body mass for each species
aggregate(body_mass_g ~ species, data = penguins, FUN = mean)

# boxplot of body mass
p <- ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_boxplot() +
  labs(x = "Species", y = "Body mass (g)")

# save the plot
ggsave("output/body_mass.png", p)

git_status(repo = demo)
