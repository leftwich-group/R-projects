# Purpose:    Run every numbered analysis script in order, each in a fresh R
#             session, so no script can depend on objects left by another;
#             then render the reports.
# Reads:      scripts/, reports/
# Writes:     Everything in data/processed/, output/ and reports/
# Runs after: Nothing. Run with Rscript run_all.R, or source this file from a
#             fresh R session.
#
# Requires the callr and quarto packages and the Quarto command-line tool
# (record the packages with renv).

scripts <- list.files(
  here::here("scripts"),
  pattern = "^[0-9]{2}_[a-z0-9_]+\\.R$",
  full.names = TRUE
)

# 00_packages.R is sourced by each script, not run on its own.
scripts <- scripts[!startsWith(basename(scripts), "00_")]

purrr::walk(scripts, \(script) {
  message("Running ", basename(script))
  # Stops with an error if the script fails, so later scripts never run on
  # missing or stale inputs.
  callr::rscript(script, wd = here::here(), fail_on_status = TRUE)
})

reports <- list.files(
  here::here("reports"),
  pattern = "\\.qmd$",
  full.names = TRUE
)

purrr::walk(reports, \(report) {
  message("Rendering ", basename(report))
  quarto::quarto_render(report)
})

message("All scripts and reports finished.")
