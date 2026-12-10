# Purpose:    Attach every package the analysis uses and load the project's
#             functions, in one place.
# Reads:      scripts/functions.R
# Writes:     Nothing
# Runs after: Nothing; sourced at the top of every other script.

# Lab code still prefixes calls from dplyr, tidyr, janitor, readr and here
# (dplyr::mutate()), so a reader can see where each function comes from.
# Attaching them below means a missing prefix still runs: the prefix is for
# the reader, and nothing enforces it.

# Placeholder list: keep only the packages this project uses.
library(tidyverse)
library(janitor)
library(here)

source(here::here("scripts", "functions.R"))
