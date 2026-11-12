# Codebook

<!-- Template placeholder. Replace the example row with real entries. -->

Written by people, not by Claude. One table per data file. State
missing-value codes, valid ranges and the meaning of every label: with these,
the optional clean-data skill can clean against this file instead of asking
about every decision. Column names are those produced by
`janitor::clean_names()`.

## `data/raw/<file.csv>`

| Column | Original name | Description | Units | Missing-value codes | Valid range or levels (with meanings) |
|---|---|---|---|---|---|
| `<name>` | <original> | <what it is> | <unit> | <e.g. 9999 = not counted> | <e.g. 0 to 500; or AL = ad libitum, EODF = every-other-day fasting> |
