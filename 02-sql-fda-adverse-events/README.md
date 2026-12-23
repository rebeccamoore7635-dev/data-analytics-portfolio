# FDA Adverse Events Analysis (SQL)

## The Data
- **Source:** [FDA Adverse Event Monitoring System (AEMS) Latest Quarterly Data Files](https://fis.fda.gov/extensions/FPD-QDE-FAERS/FPD-QDE-FAERS.html) - File type: ASCII (Raw files are not stored in this repository due to their large size)
- **Dates covered:** July-September 2026 (3rd quarter)
- **Imported tables:** `demo` (421,404 rows), `drug` (1,582,986 rows), `reac` (1,362,203 rows). Loaded into SQLite with `$` as the delimiter.

- **Tables/Columns used** (all joined on `primaryid`):
  - `demo` (one row per report): `primaryid`, `caseid`, `caseversion`, `age`, `age_cod`, `sex`, `event_dt`, `fda_dt`, `occr_country`
  - `drug` (one row per drug per report): `primaryid`, `drug_seq`, `role_cod`, `drugname`, `prod_ai`
  - `reac` (one row per reaction per report): `primaryid`, `pt` (MedDRA preferred term)

Full column definitions are in the FDA's FAERS documentation.

## Cleaning
- **Deduplication:** 421,404 reports belonged to 421,403 cases (one case had two versions). Kept the latest `caseversion` per `caseid` in `demo_clean`.
- **Deleted cases:** `DELETE26Q3.txt` lists 4,215 case IDs withdrawn by the FDA. Only 2 appeared in this quarter's data (the rest belong to earlier quarters) and were removed, leaving 421,401 cases in `demo_clean`.
- **Using the clean table:** `drug` and `reac` still contain rows for old versions and deleted cases, so every analysis query joins through `demo_clean` to filter them out.
- **Orphans:** 3 drug rows had no matching report; dropped automatically by joins.
- **Data types:** all columns imported as TEXT, so numeric fields use `CAST`

## Limitations
- Some data elements represented in the XML version of the data are not represented in the ASCII version of the data (which is the version I am using in this project) and vice versa. This could mean that some data fields that are present in the XML version may not be present in the ASCII version due to difference in formatting, and it is possible this could lead to a lower amount of readable data.
- Clinical caveat: Reports were submitted for any adverse event that occurred after the administration of a certain drug; this does not necessarily mean that the drug itself directly caused the adverse event.
