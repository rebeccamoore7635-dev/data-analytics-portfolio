# Medicare Part D Drug Spending Analysis

## Key Takeaway
[Fill in last: one or two sentences with your main finding.]

## The Question
Which drugs drive the most Medicare Part D spending, and which are growing fastest?

## The Data
- **Source:** CMS Medicare Part D Spending by Drug (data.cms.gov)
- **Size:** 14,536 rows, 46 columns
- **Years covered:** 2020 to 2024

**Columns:**
- Brand name (`Brnd_Name`)
- Generic name (`Gnrc_Name`)
- Total manufacturers (`Tot_Mftr`)
- Manufacturer name (`Mftr_Name`)
- Yearly columns, repeated for each year 2020 to 2024:
  - Total spending (`Tot_Spndng_[year]`)
  - Total dosage units (`Tot_Dsg_Unts_[year]`)
  - Total claims (`Tot_Clms_[year]`)
  - Total beneficiaries (`Tot_Benes_[year]`)
  - Average spending per dosage unit, weighted (`Avg_Spnd_Per_Dsg_Unt_Wghtd_[year]`)
  - Average spending per claim (`Avg_Spnd_Per_Clm_[year]`)
  - Average spending per beneficiary (`Avg_Spnd_Per_Bene_[year]`)
  - Outlier flag (`Outlier_Flag_[year]`)

## Process

**Tool:** Google Sheets ([view-only link](PASTE-YOUR-LINK-HERE))

**Cleaning**
- Duplicated the raw data sheet and named it `Working Data` so the original stays untouched.
- Kept only rows where `Mftr_Name` is "Overall" (3,625 of 14,536 rows). Manufacturer rows break down the same totals, so keeping them would double-count spending.
- Blank spending values appear where a drug had no reported Part D activity that year (e.g., Abilify Asimtufii in 2020). The CMS data dictionary doesn't explain blanks, so I spot-checked later years. Blanks were treated as "no data," not $0.

**Calculated columns**
- `YoY_Change_2023_2024`: percent change in total spending from 2023 to 2024, calculated as (2024 − 2023) / 2023. Left blank when 2023 spending was blank or zero, to avoid divide-by-zero errors.
- Hand-checked the first rows against the raw numbers (e.g., 44,355.04 → 10,454.60 = −76.4%). My first version divided incorrectly and produced impossible values below −100%, which I caught and fixed.
- Note: `Chg_Avg_Spnd_Per_Dsg_Unt_23_24` and `CAGR_Avg_Spnd_Per_Dsg_Unt_20_24` came with the CMS file and measure change in *price per dosage unit*, not total spending. They are different from my column.

## Findings
[Insert your chart screenshots here.]

## Limitations
[What the data can't tell you.]
