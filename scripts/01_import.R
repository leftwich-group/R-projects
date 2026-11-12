# Purpose:    Remove invalid records and recode treatment labels.
# Reads:      NA
# Writes:     data/processed/imported.rds
# Runs after: 00_packages.R

source(here::here("scripts", "00_packages.R"))

# Read raw data ----
# data/raw/ is read-only; this script only reads from it.
dat_raw <- read_csv(
  here::here("data", "raw", "raw_file.csv"),
  show_col_types = FALSE
)
message("Rows read: ", nrow(dat_raw))


# Standardise column names ----
# Lab standard: snake_case column names, applied once, here.
dat_imported <- janitor::clean_names(dat_raw)



# Save processed data ----
saveRDS(dat_imported, here::here("data", "processed", "imported.rds"))
