# R/04_eda.R

processed_file <- here::here("data", "processed", "tn_personnes_morales_clean.rds")
if (file.exists(processed_file)) {
  companies_clean <- read_rds(processed_file)
}

companies_by_gov <- companies_clean %>%
  count(governorate, name = "n_companies", sort = TRUE) %>%
  mutate(share = n_companies / sum(n_companies))

companies_by_sector <- companies_clean %>%
  count(sector, name = "n_companies", sort = TRUE) %>%
  mutate(share = n_companies / sum(n_companies))
