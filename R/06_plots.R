# R/06_plots.R

dir.create(here("outputs", "figures"), showWarnings = FALSE)

# Entreprises par gouvernorat
plot_companies_by_gov <- companies_by_gov %>%
  ggplot(aes(x = reorder(governorate, n_companies),
             y = n_companies)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Nombre d'entreprises par gouvernorat",
    x = "Gouvernorat",
    y = "Nombre d'entreprises"
  )

ggsave(
  filename = here("outputs", "figures", "companies_by_governorate.png"),
  plot = plot_companies_by_gov,
  width = 8, height = 6
)

# Top 15 secteurs
plot_companies_by_sector <- companies_by_sector %>%
  slice_max(n_companies, n = 15) %>%
  ggplot(aes(x = reorder(sector, n_companies),
             y = n_companies)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 15 secteurs par nombre d'entreprises",
    x = "Secteur",
    y = "Nombre d'entreprises"
  )

ggsave(
  filename = here("outputs", "figures", "companies_by_sector_top15.png"),
  plot = plot_companies_by_sector,
  width = 8, height = 6
)

# Exemple patchwork : gouvernorats vs secteurs (top)
combined_plot <- plot_companies_by_gov + plot_companies_by_sector +
  plot_layout(ncol = 2)

ggsave(
  filename = here("outputs", "figures", "combined_gov_sector.png"),
  plot = combined_plot,
  width = 12, height = 6
)

# --- Interactive Plots (Plotly) ---
interactive_gov <- ggplotly(plot_companies_by_gov, tooltip = c("x", "y"))
interactive_sector <- ggplotly(plot_companies_by_sector, tooltip = c("x", "y"))

# --- Map (Tunisia) ---
# Try to load Tunisia shapefile (low resolution from package if possible)
tunisia_sf <- tryCatch({
  ne_states(country = "tunisia", returnclass = "sf")
}, error = function(e) {
  NULL
})

if (!is.null(tunisia_sf)) {
  # Join with data
  # Note: Check governorate names matching between `tunisia_sf$name` and `companies_by_gov$governorate`
  # This might require some cleaning. For now, we do a basic left_join.
  
  # Standardize names for joining if needed (simplified here)
  companies_map <- companies_by_gov %>%
    mutate(name_join = governorate) # You might need a mapping table here
  
  map_data <- tunisia_sf %>%
    left_join(companies_map, by = c("name" = "name_join"))
  
  plot_map <- ggplot(map_data) +
    geom_sf(aes(fill = n_companies, text = paste(name, ":", n_companies)), color = "white") +
    scale_fill_viridis_c(option = "plasma", na.value = "grey90") +
    labs(title = "Carte des entreprises par gouvernorat") +
    theme_void()
  
  interactive_map <- ggplotly(plot_map, tooltip = "text")
} else {
  interactive_map <- NULL
}
