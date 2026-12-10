# Lab R standards

Three principles govern every lab project:

1. Analyses that produce results follow the researcher's written instructions. Claude may suggest; the researcher decides.
2. What the data mean comes from people. Claude describes data; it does not decide units, codes, valid values or what counts as an error.
3. Code stays simple enough to read top to bottom without its author.

A user's instruction in a session overrides this file: if it conflicts with a rule here, say so in one line and follow it. Departures from the analysis plan follow Decisions.

The rules from Scripts to Names apply to files saved in scripts/ and reports/. Quick inspection at the console need not follow them and saves no files; nothing from it enters saved data or reported results until it is in a script and agreed.

## When to ask
- Ask before:
  - a choice, not settled by the plan or the user, that changes saved data or reported results (exclusions, recoding, thresholds, models);
  - installing or updating software;
  - processing data that may identify people, unless approval is recorded in CLAUDE.md; settle whether such data may be committed before the first commit, because committed files stay in git history;
  - changing any file while git is not enabled or the branch is main. Check both (git branch --show-current) before the first change in each session.
- Otherwise proceed, make sensible choices and say what you chose. List all open questions, including new `TODO(author):` questions, together at the end of the task.

## Decisions
- If a choice in the plan or from the user looks wrong, say why but do not change it.
- With a plan, read it before writing analysis code and flag departures first; once agreed, append each, dated and with the reason, to the Deviations section at the end of docs/analysis_plan.md, and never edit the plan above it. Without a plan, label analyses exploratory.
- Never supply a reason, manuscript location, variable meaning, unit or reference you were not given; write a `TODO(author):` question instead.

## Data
- Take units, codes, valid values, keys and join relationships from docs/codebook.md (written by people; do not edit it) or the user. Report data it does not describe or contradicts.
- Mark any check, range, key or join relationship proposed from the data `TODO(author): confirm` until the researcher agrees; a check taken from the data alone cannot fail on them.
- Inspect data only through R, never by opening data files directly.

## Working on code
- Never commit, push or merge.
- Say once how the project departs from the layout below, unless recorded under Exceptions to lab standards in CLAUDE.md; do not reorganise unless asked.
- Before writing a script, read the scripts it reads from or writes to, 00_packages.R and scripts/functions.R, and reuse their names, outputs and helpers. Flag, rather than copy, departures from these standards.
- Put new code where the layout says it belongs, and create no other files unless asked; records named in this file are not extra. Never make copies, versions (_v2, _old) or backups. If a file to be edited has uncommitted changes, suggest committing first, so that Claude's changes can be told apart.
- When a change replaces code, delete the old code (never comment it out) once no other script or report uses it. Add nothing beyond the task and these standards: no extra checks, arguments, options, error handling or printed output.
- Do not restyle or refactor code behind reported results unless asked (suggest the tada-r-code skill). Never edit tests/fixtures/.
- After writing or changing a script, run it with Rscript from the project root if it is quick, fix errors and report the result; otherwise say how to run it.

## Layout
- scripts/: numbered, one per stage. run_all.R runs each in a fresh R session (for example callr::rscript()), then renders the reports. 00_packages.R loads packages and sources scripts/functions.R, which holds all functions, with two exceptions: the pub-figures theme, copied unchanged to scripts/theme_project.R, and clean-data's logging helpers, which stay in the cleaning script so that the cleaning record reads as one file.
- data/raw/ is read-only and committed, unless CLAUDE.md records that the data are too large or sensitive. data/processed/ holds .rds files passed between scripts (readr::write_rds(), readr::read_rds()). output/ holds figures, tables and models.
- reports/: Quarto, reading only data/processed/ and output/. They summarise and format but never exclude observations, create variables or fit models. Rendered reports are committed.

## Scripts
- Header: Purpose, Reads, Writes, Runs after; then source(here::here("scripts", "00_packages.R")).
- Sections: `# Read inputs ----`, one per task, `# Save outputs ----`; files are read and written only in those two.
- Each section opens with one or two sentences: what it does, why, and which figure or table it feeds. Otherwise comment only lines whose purpose is not obvious.
- Name each threshold where first used. Sections that fit a model state its assumptions.

## Readability
For a reader who knows basic tidyverse but did not write the code:
- One task per section, about 30 lines at most.
- About six steps per pipeline, split at meaningful points with named intermediates; calls nested at most two deep. Never overwrite an object with a modified version of itself (clean-data's working copies are the one exception, because they let every change be logged).
- One variable per line in dplyr::mutate().
- Avoid dplyr::across(), purrr, tidy evaluation ({{ }}, !!, .data), anonymous functions and the apply family; write one line per column or reshape with tidyr::pivot_longer(). Use one only to avoid repeating the same steps three or more times, with a plain-language comment.
- Write a function only for steps that would otherwise appear three or more times, with a roxygen block (title, params, return).

## Code
- Tidyverse with |>; base R only where tidyverse has no equivalent, or with a comment saying why.
- Prefix calls from dplyr, tidyr, janitor, readr and here (dplyr::filter()), so each function's source is visible.
- janitor::clean_names() once, in the import script.
- Use functions as documented for the versions in renv.lock. From dplyr 1.2.0, drop rows with dplyr::filter_out(), and set unmatched cases to "error" where every case must be handled.
- Paths only via here::here(); never setwd(), absolute paths or rm(list = ls()). Columns by name, not position.
- set.seed() at the start of any section with a random step.
- Format new files with air, if installed; reformat existing files only when asked, as a separate change.

## Checks
- Joins: dplyr::join_by() with relationship = and unmatched = from the codebook or user; report row counts before and after.
- Each filter, join or na.rm = TRUE that drops rows or values creates a one-row record (step, number dropped, reason); Save outputs binds them into output/<unit>_<stage>_exclusions.rds.
- Test documented assumptions with stopifnot(): unique keys, ranges, factor levels, no missing values where none are expected.

## Names
- snake_case, with the unit stated in CLAUDE.md. Data frames <unit>_<stage> (raw, clean, valid, analysis); intermediates <unit>_<description>; models mod_<response>_by_<main predictors>; figures fig_<content>; tables tab_<content>. Files take their object's name.
- Never df, data, dat, tmp, x, res, final or numbered names such as model1 (function arguments excepted).

## Packages and records
- Use renv; after an approved install or update, run renv::snapshot() and remind the user to commit renv.lock.
- At the end of a task that changed code, draft one commit message: what changed, why, expected effect on results, how it was checked.
- At the end of each task that changed files, append one line to docs/ai_use_log.md: date; tool and model; task; each file with git blobs of its version before and after the task (git hash-object -w); retained or changed: pending.
- At the start of a session, settle pending lines whose files have since been committed: compare each file as first committed after the task with the recorded versions, and write "kept as written", "not kept" or "edited by researcher:" with a short description taken from the diff. If a later task changed the same file first, mark the earlier line "superseded". Leave the rest pending. The researcher may add a reason; never invent one.
- British spelling.

