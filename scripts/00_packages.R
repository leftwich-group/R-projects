# Purpose:     Attach every package the analysis uses, in one place.
# Produces:    Nothing; sourced at the top of every other script.
# Runs before: Every other script.

# here, janitor and dplyr are deliberately not attached. Lab code calls them
# with their prefix (here::here(), janitor::clean_names(), dplyr::mutate()),
# so a missing prefix fails immediately instead of running silently.
# They must still be installed and recorded by renv.

# Placeholder list: keep only the packages this project uses.
library(tidyverse)
library(janitor)
library(here)