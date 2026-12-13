# Medicare Part D Drug Spending Analysis (Google Sheets)

**[View the workbook](https://docs.google.com/spreadsheets/d/1JjF9A1x7GEhOaVwAIlQP3b1XUGOxNkX7tfFdDkSKSzs/edit?usp=sharing)**

## Key Takeaway
Medicare Part D spending is highly concentrated: the top 10 generics account for about 31% of 2024 gross spending, and five drugs account for about 47% of the net growth since 2020. Four of those five growth drivers are drugs labeled Endocrine/Diabetes (semaglutide, empagliflozin, tirzepatide, dapagliflozin), while apixaban, the top spender, adds a large amount of money at a slower growth rate.

![Summary Dashboard (Downloadable PDF)](summary.pdf)

## The Question
Which drugs drive the most Part D spending, and which are adding the most?

## The Data
- **Source:** CMS Medicare Part D Spending by Drug (data.cms.gov)
- **Size:** 14,536 rows, 46 columns
- **Years covered:** 2020 to 2024
- **Spending definition:** gross drug cost per CMS (Medicare, plan, and beneficiary payments combined, before rebates).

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

**Tool:** Google Sheets ([view-only link](https://docs.google.com/spreadsheets/d/1JjF9A1x7GEhOaVwAIlQP3b1XUGOxNkX7tfFdDkSKSzs/edit?usp=sharing))

**Cleaning**
- Duplicated the raw data sheet and named it `Working Data` so the original stays untouched.
- Created a blank sheet titled 'Notes' to keep track of row numbers across sheets and tables.
- Kept only rows where `Mftr_Name` is "Overall" (3,625 of 14,536 rows). Manufacturer rows break down the same totals, so keeping them would double-count spending.
- Blank spending values appear where a drug had no reported Part D activity that year (e.g., Abilify Asimtufii in 2020). The CMS data dictionary doesn't explain blanks, so I spot-checked later years. Blanks were treated as "no data," not $0.

**Calculated columns**
- `YoY_Change_2023_2024`: percent change in total spending from 2023 to 2024, calculated as (2024 − 2023) / 2023. Left blank when 2023 spending was blank or zero, to avoid divide-by-zero errors. First few columns were manually verified for accuracy.
  - Note: `Chg_Avg_Spnd_Per_Dsg_Unt_23_24` and `CAGR_Avg_Spnd_Per_Dsg_Unt_20_24` came with the CMS file and measure change in *price per dosage unit*, not total spending. They are different from my column.
- `Rank_Spend_2024`: displays placement in ranking for total spending in 2024, calculated by using the `RANK` function on the `Tot_Spndng_2024` in descending order. Sheet was sorted in descending order of this column to verify accuracy.
- `CAGR_Spend_2020_24`: compound annual growth rate of total spending, (2024 / 2020)^(1/4) − 1. Blank when 2020 or 2024 spending was missing or zero, so drugs that entered the market after 2020 have no growth value.
- `Baseline_1M_Plus`: flags brand rows with at least $1M in 2020 spending. This was my first attempt at excluding tiny baselines, but a row-level filter on the pivot dropped drugs launched after 2020 (e.g., tirzepatide), so I removed it. The final analysis applies a $10M baseline at the generic level instead (see Analysis).
- `Category`: uses `VLOOKUP` on `Gnrc_Name` to label any drugs not in the "Categories" table as "Other."

**Analysis**
- Created a `Categories` table assigning a therapeutic category to the top 100 generics by 2024 spending (from a pivot on `Gnrc_Name`). All other drugs are labeled "Other." The 100 labeled drugs account for ~72.03% of 2024 spending.
  - Note: Categories were assigned manually and checked against MedlinePlus, so some drugs could reasonably fit more than one category.
- Decided to analyze by **generic name** rather than brand, because one generic can appear under several brand names.
- The growth analysis uses all rows (no row-level filter). Baseline filtering is applied at the generic level: CAGR is calculated only for generics with at least $10M in 2020 spending. This is a judgment call.
  - Note: `CAGR_Spend_2020_24` in Clean Data is a row-level column, while the CAGR in the "Fastest Growing Pivot" sheet is computed from generic totals. Findings for this project use the pivot version.
  - Note: Growth is measured per generic name as CAGR of total spending, 2020 to 2024, limited to generics with at least $10M in 2020 spending. Top growers are mostly recent launches, so high CAGR reflects market entry, not rising demand for established drugs.
- `Absolute_Dollar_Growth` (2024 minus 2020, blanks as $0) added to the "Fastest Growing Pivot" sheet. Unlike CAGR, it includes drugs launched after 2020, such as tirzepatide, which do not have a 2020 baseline but may have had significant growth. 
- After removing a leftover pivot filter, the growth pivot reconciled to the category pivot: 2024 total of $288.67B. Total spending grew from $194.09B (2020) to $288.67B (2024), about 10.4% per year.
- Top 5 generics by dollars added (semaglutide, apixaban, empagliflozin, tirzepatide, dapagliflozin) account for about 47% of total growth.

**Validation checks**
- Rank check: the rank-1 drug for 2024 spending is apixaban (Eliquis), and its spending matches the column maximum.
- Baseline flag check: 1,827 of 3,625 rows had at least $1M in 2020 spending (about 50%). Later replaced by the generic-level $10M cutoff.
- Label count: all rows with the category "Other" were counted to ensure that everything was correctly labeled.
- Caught and removed a leftover pivot filter that excluded about $32B of 2024 spending, found by comparing grand totals across pivots.

## Findings
### 1. Spending is concentrated
![Top 10 Generics](chart1.png)

The top 10 generics total about $88.7B of $288.7B in 2024 gross spending (31%). Apixaban alone is $20.8B (7.2%).

### 2. Growth is even more concentrated
![Dollars Added](chart2.png)

Total gross spending rose from $194.1B in 2020 to $288.7B in 2024, about 10.4% per year. Semaglutide, apixaban, empagliflozin, tirzepatide, and dapagliflozin added $44.6B, 47% of the $94.6B net increase.

### 3. Diabetes leads the labeled categories
![Spending by Category](chart3.png)

Endocrine/Diabetes totals $56.6B (about 20% of spending), ahead of Cancer ($33.1B) and Anticoagulant ($27.0B). The 100 labeled generics cover 72% of spending, so the "Other" bar is the largest single group.

## Limitations
- **Spending is gross, not net.** CMS spending figures are based on gross drug cost, meaning the total for each prescription claim, including Medicare, plan, and beneficiary payments. They do not reflect manufacturer rebates or other price concessions, which CMS is prohibited from disclosing. Actual net spending is lower than reported, and the gap is likely larger for some drugs than others, so rankings by spending may differ from rankings by net cost.
- Blank spending values were treated as 'no data,' not $0, in the Clean Data columns. In the dollar-growth calculation, a blank 2020 value counts as $0, which is why post-2020 launches show their full 2024 spending as growth.
- Categories were assigned manually, cover only the top 100 generics, and some drugs fit more than one category (e.g., dapagliflozin is used for diabetes, heart failure, and kidney disease).
- Several drugs are split across salt or formulation names (e.g., bempedoic acid and bempedoic acid/ezetimibe are separate rows), so some growth rates describe part of a drug family. Some drugs appear under multiple names (e.g., acalabrutinib vs. acalabrutinib maleate), which understates or overstates their growth and should not be read as a new launch.
- The data only covers spending from Medicare Part D, and it does not include other payers or settings that may impact rankings.
