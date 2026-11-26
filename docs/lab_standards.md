# Lab R standards

These standards apply to every lab project. An instruction from the user
in a session overrides this file, but flag any conflict with this file
or docs/analysis_plan.md before acting.

## Before starting
- Check that git is enabled and that the current branch is not main. If
  either check fails, stop and ask.
- Check that the project matches the layout below. If it does not, say
  how it differs and wait for instructions.
- Do not commit, push or merge; the user does.

## Layout
- scripts/: numbered snake_case scripts. run_all.R runs them in order,
  each in a fresh R session (for example with callr::rscript()), so
  objects pass between scripts only through saved files. It renders the
  reports last.
- scripts/00_packages.R: loads packages and sources scripts/functions/.
- scripts/functions/: all functions, one per file.
- data/raw/: read-only. Never edit or overwrite these files.
- data/processed/: data frames passed between scripts, saved as .rds.
- output/: figures, tables and model results.
- reports/: Quarto reports. They read from data/processed/ and output/,
  and may summarise data, pull values inline and format results. They
  must not exclude observations, create variables or fit models; do
  those in a script. Rendered reports are not committed.

## Data
- Inspect data only through R, never by opening data files directly.
- Apply janitor::clean_names() once, in the import script.
- docs/codebook.md is written by people; do not edit it. If it is filled
  in, check variable names and values against it before interpreting a
  variable, and report anything it does not describe or that disagrees
  with it.

## Script structure
- Before writing a new script, read the existing scripts and functions
  so that you reuse their names, outputs and helpers. Follow the
  structure set out here; if an existing script departs from it, say so
  rather than copying it.
- One script per stage of the analysis.
- Header, in this order: Purpose, Reads, Writes, Runs after.
- Next line: source(here::here("scripts", "00_packages.R")).
- Sections: # Read inputs ----, one section per task, # Save outputs ----.
  Read files only in Read inputs and write files only in Save outputs.
- Pass data between scripts with readr::write_rds() and readr::read_rds().

## Readability
The reader is a biologist or statistician who knows basic tidyverse but
did not write the code. They should be able to read each script from top
to bottom without opening another file.
- One task per section. A section should fit on one screen (about 30
  lines).
- Pipelines have no more than six steps. Split longer ones with a named
  intermediate object.
- One new or changed variable per line inside dplyr::mutate().
- Do not nest calls more than two deep; assign the inner result first.
- Avoid dplyr::across(), purrr, tidy evaluation ({{ }}, !!, .data),
  anonymous functions and the apply family. If one is genuinely shorter
  and clearer, add a plain-language comment saying what it does.
- Do not overwrite an object with a modified version of itself; give the
  result a new name.

## Code
- Tidyverse with |>. Use base R only where no tidyverse equivalent
  exists, or comment why.
- Prefix every call from dplyr, tidyr, janitor, readr and here (for
  example dplyr::filter(), dplyr::n(), tidyr::pivot_longer()). This shows
  where each function comes from and avoids masking.
- Follow the documentation for the package versions in renv.lock. Where
  available, use dplyr::case_when(.unmatched = "error") or
  dplyr::recode_values(unmatched = "error") when every case should be
  handled, and dplyr::filter_out() when dropping rows.
- Paths only through here::here(). Never setwd(), absolute paths or
  rm(list = ls()).
- Refer to columns by name, not position.
- Call set.seed() at the start of any section with a random step.
- Run air format on new files. Reformat existing files only when asked,
  as a separate change from any edit to behaviour.

## Functions
- Write a function only when the same steps would otherwise appear three
  or more times. Two repetitions stay inline. Do not write a function to
  give a single step a name; use a section heading and a comment.
- Each function does one task and has a roxygen block (title, params,
  return).

## Names
- snake_case throughout.
- Data frames: <unit>_<stage>. The unit (what one row represents) is
  stated in CLAUDE.md. Stages: raw, clean, valid, analysis.
- Intermediate objects within a script: <unit>_<description> (for
  example, beetles_counts).
- Models: mod_<response>_by_<main predictors> (for example,
  mod_mass_by_treatment).
- Figures: fig_<content>. Tables: tab_<content>.
- Saved files take the name of the object they hold (for example,
  beetles_clean.rds).
- Never name objects df, data, dat, tmp, x, res or final, and never use
  numbered names such as model1. This does not apply to function
  arguments.
- The examples describe a fictional beetle study. Take names from this
  project.

## Checks
- Joins: dplyr::join_by() with relationship = and unmatched =, and report
  row counts before and after.
- Any step that drops rows or values (filters, joins, na.rm = TRUE)
  reports how many were dropped and why. Collect these in an exclusions
  table and save it to output/ as <unit>_exclusions.rds.
- Check assumptions about the data with stopifnot(): unique keys,
  plausible ranges, expected factor levels and no missing values where
  none are expected.

## Comments
- Start each section with one or two plain sentences saying what it does
  and why.
- Comment any line whose purpose is not obvious on a first reading.
- Justify thresholds and exclusions, state model assumptions and name the
  figure or table each section feeds.
- Do not narrate every line.

## Analysis plan
- If docs/analysis_plan.md is filled in, read it before writing or
  changing analysis code. Flag any departure before making it. Once the
  user agrees, add a dated entry to docs/deviations.md giving the change
  and the reason.
- If there is no plan, label analyses as exploratory in comments and
  reports.

## Packages and software
- Use renv. Ask before installing or updating any package or software.
  After an approved change, run renv::snapshot() and remind the user to
  commit renv.lock.

## AI use
- When asked for an AI-use log line, give one line in this form: date;
  tool and model; task; what was retained or changed.

## Instruction check
End every response with: Lab standards loaded.
