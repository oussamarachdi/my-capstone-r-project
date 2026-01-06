# R/05_kpis.R

total_companies <- nrow(companies_clean)
n_governorates  <- n_distinct(companies_clean$governorate)
n_sectors       <- n_distinct(companies_clean$sector)

top_gov <- companies_by_gov %>% slice_max(n_companies, n = 1)
top_sector <- companies_by_sector %>% slice_max(n_companies, n = 1)

kpi_summary <- tibble(
  kpi = c(
    "Nombre total d'entreprises",
    "Nombre de gouvernorats couverts",
    "Nombre de secteurs",
    "Gouvernorat le plus représenté",
    "Secteur le plus représenté"
  ),
  value = c(
    formatC(total_companies, big.mark = " "),
    n_governorates,
    n_sectors,
    top_gov$governorate,
    top_sector$sector
  )
)

kpi_table <- kpi_summary %>%
  gt() %>%
  tab_header(
    title = "Indicateurs clés – Entreprises en Tunisie"
  ) %>%
  cols_label(
    kpi = "KPI",
    value = "Valeur"
  )
