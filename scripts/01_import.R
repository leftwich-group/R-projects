# Purpose:    Read the raw beetle trial data as text and standardise column
#             names, without interpreting any value.
# Reads:      data/raw/beetle_trials.csv
# Writes:     data/processed/beetles_raw.rds
# Runs after: None (first script)
#
# Delete this script if the project uses the clean-data skill: its audit and
# cleaning scripts read the raw file themselves and check its checksum.

source(here::here("scripts", "00_packages.R"))


# Read inputs ----
# Every column is read as text, with no missing-value codes, no trimming and
# blank lines kept. Types, missing values and spacing are decisions for the
# cleaning script, taken from the codebook.
beetles_raw <- readr::read_csv(
  here::here("data", "raw", "beetle_trials.csv"),
  col_types = readr::cols(.default = readr::col_character()),
  na = character(),
  trim_ws = FALSE,
  skip_empty_rows = FALSE
) |>
  janitor::clean_names()

message("Rows read: ", nrow(beetles_raw))


# Save outputs ----
readr::write_rds(
  beetles_raw,
  here::here("data", "processed", "beetles_raw.rds")
)
