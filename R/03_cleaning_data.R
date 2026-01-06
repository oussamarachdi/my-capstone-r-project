# R/03_cleaning.R

# Nettoyage + standardisation colonnes

companies_clean <- companies_raw %>%
  janitor::clean_names() %>% 
  rename(
    company_name_fr = nom_societe_fr,
    company_name_ar = nom_societe_ar,
    commercial_name_fr = nom_commercial_fr,
    commercial_name_ar = nom_commercial_ar,
    governorate = gouvernorat_ar,
    sector = detail_activite_ar,
    registration_date = date_enregistrement
  ) %>%
  mutate(
    registration_date = suppressWarnings(lubridate::ymd(registration_date)),
    year = lubridate::year(registration_date)
  ) %>%
  filter(
    !is.na(governorate),
    !is.na(sector)
  )

# Save processed dataset
processed_file <- here::here("data", "processed", "tn_personnes_morales_clean.rds")
dir.create(here::here("data", "processed"), showWarnings = FALSE)
write_rds(companies_clean, processed_file)
