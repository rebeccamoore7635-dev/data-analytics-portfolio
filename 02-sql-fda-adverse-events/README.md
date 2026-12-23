# FDA Adverse Events Analysis (SQL)

## The Data
- **Source:** [FDA Adverse Event Monitoring System (AEMS) Latest Quarterly Data Files](https://fis.fda.gov/extensions/FPD-QDE-FAERS/FPD-QDE-FAERS.html) - File type: ASCII (Raw files are not stored in this repository due to their large size)
- **Dates covered:** July-September 2026 (3rd quarter)
- **Imported tables:** `demo` (421,404 rows), `drug` (1,582,986 rows), `reac` (1,362,203 rows). Loaded into SQLite with `$` as the delimiter.

- **Tables/Columns used** (all joined on `primaryid`):
  - `demo` (one row per report): `primaryid`, `caseid`, `caseversion`, `age`, `age_cod`, `sex`, `event_dt`, `fda_dt`, `occr_country`
  - `drug` (one row per drug per report): `primaryid`, `drug_seq`, `role_cod`, `drugname`, `prod_ai`
  - `reac` (one row per reaction per report): `primaryid`, `pt` (MedDRA preferred term)
  - *Full column definitions are in the FDA's FAERS documentation.*

## Cleaning
- **Deduplication:** 421,404 reports belonged to 421,403 cases (one case had two versions). Kept the latest `caseversion` per `caseid` in `demo_clean`.
- **Deleted cases:** `DELETE26Q3.txt` lists 4,215 case IDs withdrawn by the FDA. Only 2 appeared in this quarter's data (the rest belong to earlier quarters) and were removed, leaving 421,401 cases in `demo_clean`.
- **Using the clean table:** `drug` and `reac` still contain rows for old versions and deleted cases, so every analysis query joins through `demo_clean` to filter them out.
- **Orphans:** 3 drug rows had no matching report; dropped automatically by joins.
- **Data types:** all columns imported as TEXT, so numeric fields use `CAST`

## Analysis 
- **Counting rule:** a drug counts once per report, and only when it is the primary suspect (`role_cod = 'PS'`). Drugs are grouped by active ingredient (`prod_ai`, upper-cased and trimmed) to merge brand names and spelling variants.
- **Data quality:** 0 primary-suspect rows were missing an active ingredient.
- **Top result:** dupilumab had the most primary-suspect reports (45,033), followed by tirzepatide (19,276) and semaglutide (10,206).
  - **Note:** the top of this list is not a ranking of "most dangerous drugs." It's a ranking of who generates the most reports.

## Limitations
- **Clinical caveat:** Reports were submitted for any adverse event that occurred after the administration of a certain drug; this does not necessarily mean that the drug itself directly caused the adverse event.
- **Patient support programs:** Many newer biologics (dupilumab, risankizumab, bimekizumab, nemolizumab, upadacitinib) have manufacturer-run programs that submit reports on enrolled patients, which can inflate counts. I believe this is a known pattern in FAERS, but verify it before stating it as fact.
- **Wide use and media attention:** Tirzepatide and semaglutide are heavily prescribed and widely discussed, and both categories tend to generate more reporting.
- **Newness:** Newly launched drugs often get a burst of reporting early on.
- **Formatting differences:** Some data elements represented in the XML version of the data are not represented in the ASCII version of the data (which is the version I am using in this project) and vice versa. This could mean that some data fields that are present in the XML version may not be present in the ASCII version due to difference in formatting, and it is possible this could lead to a lower amount of readable data.
