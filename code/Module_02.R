#------------------------------------#
# MB5370: Techniques in Marine Science 1
# Programming Fundamentals
# Jake Davis
# Workshop 2 - Visualisation
#------------------------------------#

# Workshop 02. Data Visualisation ####

# Load packages ####
library(tidyverse)

# Explore the mpg dataset ####

# View the dataset
mpg

# Examine its structure
str(mpg)

# Open the help documentation
?mpg

# Create your first ggplot ####

ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy))

# Understanding the grammar of graphics ####

# Map vehicle class to colour
ggplot(data = mpg) +
  geom_point(
    mapping = aes(
      x = displ,
      y = hwy,
      color = class
    )
  )

# More aesthetic mappings ####

# Change point size by vehicle class
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy, size = class))

# Change point transparency by vehicle class
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy, alpha = class))

# Change point shape by vehicle class
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy, shape = class))

# Set all points to the same colour
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy), color = "blue")

# Aesthetic mapping exercise ####

# Map colour to a logical condition
ggplot(data = mpg) +
  geom_point(
    mapping = aes(
      x = displ,
      y = hwy,
      colour = displ < 5
    )
  )

# Facet and panel plots ####

# Create separate panels for each vehicle class
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_wrap(~ class, nrow = 2)

# Facet using two variables ####

# Create panels using drivetrain and number of cylinders
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_grid(drv ~ cyl)

# Facet only by number of cylinders
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_grid(. ~ cyl)

# Layering multiple geoms ####

# Plot the raw data and a smooth line together
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy)) +
  geom_smooth(mapping = aes(x = displ, y = hwy))

# Use a global aesthetic mapping
ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point() +
  geom_smooth()

# Apply colour only to the points
ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point(mapping = aes(colour = class)) +
  geom_smooth()

# Use different data in a specific layer ####

ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point(mapping = aes(colour = class)) +
  geom_smooth(
    data = filter(mpg, class == "subcompact"),
    se = FALSE
  )

# Layering exercise ####

# Global mappings shared by both layers
ggplot(data = mpg, mapping = aes(x = displ, y = hwy)) +
  geom_point() +
  geom_smooth()

# Same plot with mappings specified separately
ggplot() +
  geom_point(
    data = mpg,
    mapping = aes(x = displ, y = hwy)
  ) +
  geom_smooth(
    data = mpg,
    mapping = aes(x = displ, y = hwy)
  )

# Transformations and statistics ####

# Explore the diamonds dataset
diamonds

# Examine its structure
str(diamonds)

# Bar chart of diamond cut
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut))

# Statistical transformations ####

# Recreate the bar chart using stat_count()
ggplot(data = diamonds) +
  stat_count(mapping = aes(x = cut))

# Override the default statistical transformation ####

# Create a small summary dataset
demo <- tribble(
  ~cut, ~freq,
  "Fair", 1610,
  "Good", 4906,
  "Very Good", 12082,
  "Premium", 13791,
  "Ideal", 21551
)

# View the dataset
demo

# Plot the supplied frequencies rather than counting observations
ggplot(data = demo) +
  geom_bar(
    mapping = aes(x = cut, y = freq),
    stat = "identity"
  )

# Plot proportions instead of counts ####

ggplot(data = diamonds) +
  geom_bar(
    mapping = aes(
      x = cut,
      y = stat(prop),
      group = 1
    )
  )

# Plot statistical details ####

ggplot(data = diamonds) +
  stat_summary(
    mapping = aes(x = cut, y = depth),
    fun.min = min,
    fun.max = max,
    fun = median
  )

# Aesthetic adjustments ####

# Colour bar outlines by cut
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, colour = cut))

# Fill bars by cut
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = cut))

# Fill bars according to diamond clarity
ggplot(data = diamonds) +
  geom_bar(mapping = aes(x = cut, fill = clarity))

# Position adjustments ####

# Overlay bars using transparency
ggplot(data = diamonds, mapping = aes(x = cut, fill = clarity)) +
  geom_bar(alpha = 1/5, position = "identity")

# Overlay bar outlines with no fill
ggplot(data = diamonds, mapping = aes(x = cut, colour = clarity)) +
  geom_bar(fill = NA, position = "identity")

# Position = "fill" ####

ggplot(data = diamonds) +
  geom_bar(
    mapping = aes(x = cut, fill = clarity),
    position = "fill"
  )

# Position = "dodge" ####

ggplot(data = diamonds) +
  geom_bar(
    mapping = aes(x = cut, fill = clarity),
    position = "dodge"
  )

# Jitter overlapping points ####

ggplot(data = mpg) +
  geom_point(
    mapping = aes(x = displ, y = hwy),
    position = "jitter"
  )

# General ggplot template:
#
# ggplot(data = <DATA>) +
#   <GEOM_FUNCTION>(
#     mapping = aes(<MAPPINGS>),
#     stat = <STAT>,
#     position = <POSITION>
#   ) +
#   <FACET_FUNCTION>

