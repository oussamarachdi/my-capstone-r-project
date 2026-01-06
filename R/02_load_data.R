# R/02_load_data.R

library(readr)

raw_file <- here::here("data", "raw", "tn_personnes_morales.csv")

companies_raw <- readr::read_csv(
  file = raw_file,
  locale = locale(encoding = "UTF-8"),
  show_col_types = FALSE
)

# glimpse(companies_raw)
