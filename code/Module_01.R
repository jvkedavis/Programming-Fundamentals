#------------------------------------#
# MB5370: Techniques in Marine Science 1
# Programming Fundamentals
# Jake Davis
# 22 September 2026
#------------------------------------#

# Workshop 01. Introduction ####


# R syntax and working in scripts ####
# This section introduces us to R by running simple calculations
# inside a script.

# Basic arithmetic (e.g. wrangling sea surface temperatures)
24.5 + 1.2
32.0 / 4

# Sequences and indexed outputs
2 + 1
1:30


# Functions and arguments ####

# Create an object containing an age
years_old <- 25.7

# Round the value
round(years_old)

# Round down
floor(years_old)

# Change the value to include more decimal places
years_old <- 25.765

# Round to two decimal places
round(years_old, 2)

# Look at the arguments for round()
args(round)

# Open the help page for round()
?round


# Objects and assignment ####
# This section focuses on understanding how data is stored in R
# and why that matters.

# Save a single value
coral_count <- 42

# Save a vector containing multiple fish lengths in mm
fish_lengths <- c(124, 152, 98, 221, 146)

# Manipulate objects
coral_count + 1
coral_count + coral_count

# R is case sensitive
Coral_Count <- 1
coral_count + Coral_Count


# Debugging code ####

# Field survey data
quadrat_area_m2 <- 0.25
number_of_quadrats <- 16

# Calculate total area surveyed
total_area_surveyed <- quadrat_area_m2 * number_of_quadrats

# Print the result
print(total_area_surveyed)


# Packages ####

# IMPORTANT:
# install.packages("tidyverse")
#
# Run the line above in the CONSOLE if tidyverse is not installed.
# Package installation should not normally be included as executable
# code in your script.

# Load tidyverse into the current R session
library(tidyverse)

# Individual tidyverse packages could instead be loaded with:
# library(dplyr)
# library(ggplot2)


# Data types ####

# Assign different types of values
site_name <- "Heron_Island"
transect_depth_m <- 12.5
bleaching_present <- TRUE

# Check their classes
class(site_name)
class(transect_depth_m)
class(bleaching_present)

# Examine their structures
str(site_name)
str(transect_depth_m)
str(bleaching_present)


# Rounding numbers ####

# Tracking the age of an old-growth Porites coral colony
years_old <- 25.765

# Round for a summary report
round(years_old, 2)


# Manipulating outputs ####

# Make variables
years_old <- 25.765
rounded_age <- round(years_old, 1)

# Combine text and data
paste("Average colony age is", rounded_age, "years old")


# Data structures ####


# Vectors ####

# Numeric vector
fish_lengths <- c(124, 152, 98, 221, 146)

# Character vector
coral_spp <- c("Porites", "Acropora", "Montastrea")

# Check their classes
class(fish_lengths)
class(coral_spp)

# R vectors contain elements of a common type
notes_vector <- c("Acropora", 27.5, TRUE)

# Examine what R has done
notes_vector
class(notes_vector)


# Lists ####

# Lists can contain different data types
notes <- list("Acropora", 27.5, TRUE)

# View the list
notes

# Retrieve the first element
notes[[1]]


# Data frames ####

# Create a simple marine biological data frame
my_dataframe <- data.frame(
  no = c(1, 2, 3),
  species = c("Plectropomus", "Scarus", "Pomacentrus"),
  present = c(TRUE, FALSE, TRUE)
)

# View the data frame
my_dataframe

# Examine its structure
str(my_dataframe)

# Convert the numeric ID column to a categorical factor
my_dataframe$no <- as.factor(my_dataframe$no)

# Check the structure again
str(my_dataframe)


# End of Workshop 1 R script ####

