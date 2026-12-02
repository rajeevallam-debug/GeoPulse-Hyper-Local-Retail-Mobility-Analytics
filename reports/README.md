# GeoPulse Reports

This folder contains report guidance and reusable Markdown templates for the GeoPulse project. It covers business locations, smart mobility observations, pedestrian counts, and the workbook's data-quality worksheets.

## Contents

- [`data_quality/`](data_quality/README.md): workbook inventory, source-grounded observations, and a data-quality assessment template.
- [`weekly_progress/`](weekly_progress/README.md): weekly update guidance and a progress report template.
- [`analysis_findings/`](analysis_findings/README.md): evidence-based analysis note template.
- [`final_report/`](final_report/README.md): end-to-end final report template.

## Source review

The available source workbook is `GeoPulse_Cleaned_Data_Quality_FIXED.xlsx`. It was attached to the referenced project conversation and was readable during preparation. Its main data sheets contain the following number of records, excluding the first row:

| Worksheet | Records | What the name indicates |
|---|---:|---|
| `Businesses_dataset_20261111` | 65,456 | Business records |
| `smart_mobility_dataset` | 5,000 | Smart mobility observations |
| `Bi-Annual_Pedestrian_Counts_202` | 114 | Bi-annual pedestrian count records |

The workbook also contains `DQ_Summary`, `Field_Quality`, and `DQ_Findings`. On inspection, the labels/headers needed to interpret the values in these quality worksheets are absent or blank. Their numbers are therefore not reported here as quality metrics or findings. No weekly activity history was available, and no analytical outcomes were independently calculated for these templates.

## Reporting principles

1. Separate observed results from interpretation and recommendations.
2. Name the source file, worksheet, date/version, filters, and analysis period for every result.
3. Define each metric, denominator, unit, and treatment of missing or duplicate records.
4. Use `Not assessed` or `Not available` where evidence is missing; do not substitute zero.
5. Do not claim a trend or comparison unless the dates and methods are comparable.
6. Keep sensitive or identifying data out of public reports unless approved for release.

## Suggested workflow

1. Copy the relevant template and rename it with a date or reporting period.
2. Confirm the workbook version, schema, and row counts before analysis.
3. Recompute quality metrics from the source data and record validation rules.
4. Link findings to reproducible queries, notebooks, or charts when available.
5. Review conclusions and limitations before sharing.
