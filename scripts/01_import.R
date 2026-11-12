# Purpose:    Read the raw beetle trial data and standardise column names.
# Reads:      data/raw/beetle_trials.csv
# Writes:     data/processed/beetles_imported.rds
# Runs after: None (first script)

source(here::here("scripts", "00_packages.R"))


# Read inputs ----
# data/raw/ is read-only; this script only reads from it.
beetles_raw <- read_csv(
  here::here("data", "raw", "beetle_trials.csv"),
  show_col_types = FALSE
)
message("Rows read: ", nrow(beetles_raw))


# Standardise column names ----
# Lab standard: snake_case column names, applied once, here.
beetles_imported <- janitor::clean_names(beetles_raw)


# Save outputs ----
saveRDS(
  beetles_imported,
  here::here("data", "processed", "beetles_imported.rds")
)
