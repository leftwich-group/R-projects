# Purpose:  Run every numbered analysis script in order, each in a fresh R
#           session, so no script can depend on objects left by another.
# Produces: Everything in data/processed/ and output/.
# Usage:    Rscript run_all.R, or source this file from a fresh R session.
#
# Requires the callr package (record it with renv).

scripts <- list.files(
  here::here("scripts"),
  pattern = "^[0-9]{2}_[a-z0-9_]+\\.R$",
  full.names = TRUE
)

# 00_ scripts are not part of the pipeline: 00_packages.R is sourced by each
# script, and any other 00_ script (such as an audit) only reports.
scripts <- scripts[!startsWith(basename(scripts), "00_")]

purrr::walk(scripts, \(script) {
  message("Running ", basename(script))
  # Stops with an error if the script fails, so later scripts never run on
  # missing or stale inputs.
  callr::rscript(script, wd = here::here(), fail_on_status = TRUE)
})

message("All scripts finished.")
