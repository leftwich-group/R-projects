# <Project title>

<!--
  Adapted from the TADA-Wiki README template (MIT licence, copyright
  Edward R. Ivimey-Cook; see docs/TADA_Wiki_LICENSE.txt).
  Replace everything in <ANGLE BRACKETS>, delete what does not apply, and
  delete these comments before archiving.
-->

Associated manuscript: <AUTHORS> (<YEAR>), *<JOURNAL>*. <DOI>

## Contact

<NAME>, <EMAIL>

## Funding

<FUNDER>, grant <NUMBER>.

## Licence

Code: <e.g. MIT; see LICENSE>
Data: <e.g. CC BY 4.0>

## Data

<Raw data are in data/raw/. If they are too large or sensitive to be stored
in this repository, say where they are held, with a persistent identifier,
how to obtain them and any access restrictions.>

Every variable, with units, is described in `docs/codebook.md`.

## Software environment

R v<VERSION>. The full package environment is recorded in `renv.lock`.

LLM use: <none, or a short description; details in docs/ai_use_log.md>

## How to run

1. Open the project folder in Positron, or `<project>.Rproj` in RStudio.
2. Run `renv::restore()` to install the recorded package versions.
3. Place the raw data in `data/raw/`.
4. Run `Rscript run_all.R`, or source `run_all.R` from a fresh R session.

| Script | Reads | Writes | Purpose |
|---|---|---|---|
| `scripts/01_import.R` | `data/raw/<file>` | `data/processed/<unit>_raw.rds` | Read raw data as text and standardise column names |

Total runtime approximately <TIME>. <Flag any slow or memory-hungry step.>

## Files

    data/raw/            Raw data. Read-only; never written by any script.
                         Committed unless too large or sensitive.
    data/processed/      Written by scripts; safe to delete and regenerate.
    scripts/             Analysis scripts, numbered in run order.
    scripts/functions.R  Every function the scripts use.
    output/              Figures, tables and saved models.
    reports/             Quarto reports and their rendered output, which
                         read from data/processed/ and output/.
    docs/                Codebook, AI-use log, the lab standards this
                         project follows, the TADA-Wiki licence and, if
                         there is one, the analysis plan with its
                         deviations.

## Results in the manuscript

| Manuscript | Produced by |
|---|---|
| <Table 1> | `<script>`, section `<name>` |

## Reproducibility notes

- Seeds are set at the start of <script, section>.
