# R/01_packages.R

# --- Install (à faire dans la console une fois) ---
#install.packages(c(
# "tidyverse", "lubridate", "ggplot2", "patchwork",
# "here", "gt", "readxl", "janitor", "scales",
# "plotly", "sf", "rnaturalearth", "rnaturalearthdata"
#))

library(tidyverse)
library(lubridate)
library(ggplot2)
library(patchwork)
library(here)
library(gt)
library(readxl)
library(janitor)
library(scales)
library(plotly)
library(sf)
library(rnaturalearth)
library(rnaturalearthdata)

# Options globales
theme_set(theme_minimal(base_size = 13))

options(
  scipen = 999,   # éviter la notation scientifique
  dplyr.summarise.inform = FALSE
)
