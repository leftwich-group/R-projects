# Codebook

<!-- Template placeholder. Replace the example row with real entries. -->

Written by people, not by Claude. One table per data file. State
missing-value codes, valid ranges and the meaning of every label: with these,
the optional clean-data skill can clean against this file instead of asking
about every decision. Column names are those produced by
`janitor::clean_names()`.

Written by: <name>
Version: <YYYY-MM-DD>
Raw file: `data/raw/<file>`
One row is: <unit, e.g. one worm>
ID column: `<name>`; each ID appears <once / once per `<column>`>
Key fields (a row missing any is of no use to any planned analysis):
<`a`; `b` / none>
Design: <factors and their levels>; expected rows per combination:
<n / see a table below / none>; combinations not in the design:
<list / none>
Missing in every column: <e.g. empty cell; `NA` / none>
Save cleaned data: <yes, as `data/processed/<unit>_clean.rds` / no>

CSV only. Delete this line if the file is comma-separated, uses a decimal
point, is in UTF-8 and holds only the header and records: delimiter
<comma / semicolon / tab>; decimal mark <point / comma>; encoding
<e.g. UTF-8 / latin1>; lines that are not records <e.g. a units row under
the header; notes after the last record / none>

Excel only. Delete this line for a CSV file: sheet <name>; table
<e.g. A3:F214>; date system <1900 / 1904>; hidden rows, columns or sheets
<none / keep / exclude, listing them>; merged cells or values typed once
for a block <none / fill down `<column>` / leave missing>; calculated
columns <names / none>; formatting or comments that carry meaning
<e.g. red rows = died / none>

## How to fill this in

- Text between angle brackets, such as <name>, is a placeholder: replace
  it. A value with a single bracket, such as `<0.05`, is a value.
- Put exact text in backticks: original names, missing codes, levels and
  variants.
- Write an empty cell as the words empty cell.
- Separate items with semicolons.
- Write "none" where there is nothing: no missing codes, no limits, no
  known variants. Leave a cell blank only if it is not yet known; it will
  be asked about.
- Types: text (free text), label (one of the listed levels), integer,
  number, or date (with its format, e.g. YYYY-MM-DD).
- Ranges: "0 to 500" includes both ends. Otherwise give one or two bounds
  joined by "and": "at least 0" or "above 0"; "at most 500" or "under
  500". For example, "above 0 and under 500". Dates take the same forms.
- Missing-value codes: give each code's meaning, e.g. `9999` = not
  counted. Values beyond a limit of detection (`<0.05`, `<LOD`) can be
  listed here too, with their meaning.
- Known variants: `dauf` -> `daf`. They match exactly, so `Dauf` is not
  covered.
- Nothing here is applied until the plan built from it has been
  confirmed.

## Columns

| Column | Original name (exact) | Description | Type | Units | Missing-value codes | Valid range or levels, with meanings | Known variants |
|---|---|---|---|---|---|---|---|
| `<name>` | `<header text>` | <what it is> | <type> | <unit / none> | <e.g. `9999` = not counted / none> | <e.g. 0 to 500; or `AL` = ad libitum; `EODF` = every-other-day fasting> | <e.g. `dauf` -> `daf` / none> |

## Rules across columns

Conditions that every row must meet, or none. Say how a missing value
counts. Allowed actions: set a named column to missing for query; exclude
row; stop.

| Condition | Columns | Action |
|---|---|---|
| <e.g. `eggs` is 0 or missing when `sex` is `male`; a missing `sex` breaks the rule> | <`sex`; `eggs`> | <e.g. set `eggs` to missing for query> |

## Rules for values that break the codebook

Choose one allowed action for each row. To treat some columns
differently, add a row naming them; it overrides "all" for those columns.
"Use listed level" is allowed only if the column's listed levels stay
distinct once case is ignored (allele and strain symbols often do not).

| Breach | Columns | Allowed actions | Action |
|---|---|---|---|
| Spaces at the ends of a value | all | trim; stop | |
| Repeated spaces inside a value | all | squish; stop | |
| Label equal to a listed level once case is ignored | all labels | use listed level; stop | |
| Label not listed, after known variants | all labels | set to missing for query; exclude row; stop | |
| Value not readable as the column's type | all | set to missing for query; exclude row; stop | |
| Value outside the valid range | all | set to missing; set to missing for query; exclude row; stop | |
| Row missing the ID | ID column | exclude row; stop | |
| Row missing a key field | key fields | exclude row; stop | |
| Rows identical in every column | all | keep one copy; exclude every copy; stop | |
| Repeated ID, rows differ | ID column | keep first copy in file order; exclude every copy; stop | |
| Combination not in the design | design | report; stop | |
| Group size differs from the design | design | report; stop | |
| Malformed record (CSV only) | all | exclude row; stop | |
