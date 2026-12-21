# Purpose: This script sets up all paths and object names for data processing and analysis for our project investigating landowner interest in temporary versus permanent conservation programs for private lands.
# Author: Kristin P. Davis

library(here)

# Paths list ----
paths <- list(
  # Survey data downloaded from Zenodo (see data/README.md), and the data created from it by the processing scripts
  data            = here("data"),
  # Covariate information
  metadata        = here("metadata"),

  # Outputs
  tables          = here("output", "tables"),
  factor_analysis = here("output", "factor_analysis"),
  famd            = here("output", "famd"),
  model           = here("output", "multinomial_regression"),
  figures         = here("output", "figures")
)

# Create the output folders if they don't exist ----
for (path in c(paths$tables, paths$factor_analysis, paths$famd, paths$model, paths$figures)) {
  if (!dir.exists(path)) dir.create(path, recursive = TRUE)
}

# Data object names ----
name_survey_data      <- "data_survey.csv"           # survey data from Zenodo
name_survey_formatted <- "data_survey_formatted.csv" # output of 00_processing/01_data_format.qmd
name_data_for_model   <- "data_for_model.rda"        # output of 00_processing/03_data_create_model_variables.qmd

# Color palette for interest groups (used in the figures) ----
# Colorblind-safe: Paul Tol's vibrant colors, with his muted indigo for easement, so the groups run red to indigo from uninterested to easement
palette_interest_groups <- c(
  "Easement"                 = "#332288",
  "Habitat lease interested" = "#33BBEE",
  "Habitat lease curious"    = "#009988",
  "Habitat lease unsure"     = "#EE7733",
  "Uninterested"             = "#CC3311"
)
