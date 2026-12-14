# FDA Adverse Events Analysis (SQL)

## The Data
- **Source:** [FDA Adverse Event Monitoring System (AEMS) Latest Quarterly Data Files](https://fis.fda.gov/extensions/FPD-QDE-FAERS/FPD-QDE-FAERS.html) - File type: ASCII
- **Dates covered:** July-September 2026 (3rd quarter)

## Limitations
- Some data elements represented in the XML version of the data are not represented in the ASCII version of the data (which is the version I am using in this project) and vice versa. This could mean that some data fields that are present in the XML version may not be present in the ASCII version due to difference in formatting, and it is possible this could lead to a lower amount of readable data.
- Clinical caveat: Reports were submitted for any adverse event that occurred after the administration of a certain drug; this does not necessarily mean that the drug itself directly caused the adverse event.
