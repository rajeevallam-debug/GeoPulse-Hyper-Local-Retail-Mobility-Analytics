# Dashboard README

## Purpose

This document describes a proposed dashboard for exploring the data and data-quality information in `GeoPulse_Cleaned_Data_Quality_FIXED(1).xlsx`. The workbook contains three distinct datasets. The dashboard should keep them as separate views because the workbook does not document a shared record key or a supported method for joining them.

## Evidence and design convention

- **Observed workbook facts** below describe sheet names, fields, row counts, and data-quality figures present in the workbook.
- **Proposed dashboard design** describes useful views that can be built from those fields. It is a recommendation, not a claim that a dashboard or validated business KPI already exists.
- No business definitions, causal relationships, targets, or performance thresholds are supplied in the workbook. Do not imply them in labels or conclusions.

## Intended audience

**Proposed:** Analysts, planners, and project stakeholders who need to inspect the three datasets separately, explore their geographic and time dimensions where available, and understand documented data-quality issues. The workbook does not identify a formal audience or decision process.

## Data source and observed workbook structure

Source file: `GeoPulse_Cleaned_Data_Quality_FIXED(1).xlsx`.

| Worksheet | Observed contents | Workbook row count |
|---|---|---:|
| `Businesses_dataset_20261111` | Business names and city, ZIP, borough, community board, council district, building/parcel/census identifiers, and coordinates | 65,456 cleaned rows |
| `smart_mobility_dataset` | Timestamped location observations with traffic, weather, accident-report, sentiment, ride-sharing-demand, parking, emissions, energy, and traffic-condition fields | 5,000 rows |
| `Bi-Annual_Pedestrian_Counts_202` | Street locations and pedestrian count fields by survey period and daypart | 114 rows |
| `DQ_Summary` | Before/after row, missing-cell, and duplicate-row summary for the three datasets | 3 summary rows |
| `Field_Quality` | Per-field missing counts/percentages, data type, and distinct-value counts | 145 field rows |
| `DQ_Findings` | Recorded issue, field, count, and action/recommendation | 68 findings rows |

The business dataset name includes `20261111`; that is part of the sheet name and does not, by itself, establish a refresh or publication date. The smart mobility timestamps span **2024-03-01 00:00 through 2024-03-18 08:35**. Pedestrian survey columns cover periods labeled from **May 2007 through May 2026**, with May/September or October/June labels depending on year and AM/PM/MD dayparts. The workbook does not define the `MD` abbreviation.

### Observed data-quality summary

The `DQ_Summary` sheet reports:

| Dataset | Original rows | Cleaned rows | Rows removed | Missing cells before → after | Duplicate rows before → after |
|---|---:|---:|---:|---:|---:|
| Businesses | 74,271 | 65,456 | 8,815 | 206,788 → 199,166 | 8,814 → 0 |
| Smart mobility | 5,000 | 5,000 | 0 | 0 → 0 | 0 → 0 |
| Pedestrian counts | 114 | 114 | 0 | 360 → 360 | 0 → 0 |

These are the workbook's reported quality figures; they are not independent validation results. In particular, the cleaned business data still has substantial missingness, and the pedestrian missing-cell count remains unchanged after cleaning.

## Proposed dashboard pages

### 1. Overview and data quality

Show the three datasets as separate sections or selectable cards. Useful supported indicators include:

- Current row count for each dataset.
- Business distinct `Business Name` count as a separate field-level indicator, clearly labeled as distinct names rather than verified unique businesses. `Field_Quality` reports 61,064 distinct names.
- Rows removed and duplicate-row counts before and after cleaning, using `DQ_Summary`.
- Missing cells before and after cleaning, and missing percentage by field from `Field_Quality`.
- A ranked table of fields with the largest missing counts/percentages, plus `DQ_Findings` recommendations.

Do not add a cross-dataset grand total: each row represents a different kind of record.

### 2. Business locations

**Observed fields available for display or filtering:** `Business Name`, `City`, `ZIP Code`, `Borough`, `Community Board`, `Council District`, `BIN`, `BBL`, `Census Tract (2010)`, `Latitude`, and `Longitude`.

**Proposed visuals and indicators:**

- Row count and distinct business-name count, with the distinct-name caveat above.
- Map of rows with usable latitude/longitude; show records without usable coordinates separately in a data-quality count.
- Bar chart of row counts by borough or city, with missing category values visible rather than silently omitted.
- Table for business name and available geographic/building identifiers.

**Proposed filters:** borough, city, ZIP code, community board, council district, and census tract. Treat identifier fields as categorical values even if they appear numeric. There is no business date field in this sheet, so a time trend or date filter is unsupported.

### 3. Smart mobility observations

**Observed fields:** `Timestamp`, `Latitude`, `Longitude`, `Vehicle_Count`, `Traffic_Speed_kmh`, `Road_Occupancy_%`, `Traffic_Light_State`, `Weather_Condition`, `Accident_Report`, `Sentiment_Score`, `Ride_Sharing_Demand`, `Parking_Availability`, `Emission_Levels_g_km`, `Energy_Consumption_L_h`, and `Traffic_Condition`.

**Proposed visuals and indicators:**

- Observation count and timestamp range.
- Time series of average `Traffic_Speed_kmh`, `Vehicle_Count`, or `Road_Occupancy_%`, with aggregation interval and units shown.
- Distribution of records by `Traffic_Condition`, `Traffic_Light_State`, and `Weather_Condition`.
- Map of observation coordinates, optionally colored by `Traffic_Condition`.
- Numeric summaries (such as average) for `Sentiment_Score`, `Ride_Sharing_Demand`, `Parking_Availability`, `Emission_Levels_g_km`, and `Energy_Consumption_L_h`, preserving each source field's label and unit where present.
- Count of rows where `Accident_Report` is marked `1`, alongside the total observation count. This describes the flag in the data and should not be presented as a verified incident rate.

**Proposed filters:** timestamp range, traffic condition, traffic-light state, weather condition, and accident-report flag. Coordinate filters or map selection may be offered where the chosen dashboard platform supports them.

The workbook does not document the collection method, sampling frequency, representativeness, or definitions of the measures and categories. Avoid interpreting correlations or presenting the fields as validated real-time operational signals.

### 4. Pedestrian counts

**Observed fields:** `Borough`, `Street_Nam`, `From_Stree`, `To_Street`, `Iex`, `the_geom`, `OBJECTID`, `Loc`, and period/daypart columns such as `May07_AM`, `Sept07_PM`, `Oct24_MD`, and `May26_PM`.

**Proposed visuals and indicators:**

- Street-segment table and map using the available street and geometry fields where the selected tool can interpret `the_geom`.
- Comparison of count fields by survey period and daypart, after reshaping the wide period columns into a period/daypart structure for visualization.
- Borough comparison for a selected survey period/daypart.
- Count of records and missing values for the selected period field.

**Proposed filters:** borough, street name, and selected survey period/daypart. The period labels are not a continuous annual time series: available surveys vary by month and daypart, and `MD` is undefined in the workbook. Show the literal period labels and avoid implying a regular cadence or interpolating absent periods.

## KPI and chart rules

1. Label record counts as **rows** or **observations**, not as organizations, trips, incidents, or people unless independently defined.
2. Display aggregation and units for averages, sums, and rates. Do not combine values with different units.
3. Do not invent targets, thresholds, scores, or causal interpretations.
4. Keep missing or unlocated records visible in quality indicators; map and category charts may otherwise exclude them.
5. Keep each page connected to its own worksheet/table. The workbook does not establish a safe join between the three source datasets.

## Refresh and update guidance

The workbook provides no automated refresh procedure or update schedule. A proposed manual update process is:

1. Obtain the replacement workbook from its authoritative source and record its source, extraction/update date, and version.
2. Confirm that the three source sheets, field names, types, and geographic/time fields remain compatible. Do not rely on sheet names alone as version metadata.
3. Re-run the same documented cleaning and quality checks that produced the replacement workbook, and update the `DQ_Summary`, `Field_Quality`, and `DQ_Findings` sheets. Preserve the before/after definitions so figures remain comparable.
4. Refresh each dashboard page from its corresponding worksheet and confirm row counts, time coverage, category values, and missingness against the workbook.
5. Record the dashboard refresh date and source workbook version. If a field or schema changes, revise the relevant page and this README before publishing.

The workbook's `DQ_Summary` gives row counts but does not describe the cleaning rules in enough detail to reproduce them. Treat any refresh as provisional until those rules and the upstream source are confirmed.

## Limitations

- Three unrelated datasets are packaged together; no documented common key or join method is provided.
- The workbook does not document source provenance, collection methods, update cadence, representativeness, or definitions for many fields.
- Business records retain many missing values: the summary reports 199,166 missing cells after cleaning. Location and geographic breakdowns may therefore cover only a subset.
- The smart mobility sheet has 5,000 rows and timestamps within an 18-day window in March 2024; it should not be labeled as current or continuous live traffic without external confirmation.
- Pedestrian data has only 114 street-segment rows and 360 missing cells reported after cleaning. Survey periods and dayparts are stored as separate wide columns, and the survey cadence is irregular in the visible labels.
- `DQ_Summary` and `Field_Quality` are workbook-provided quality summaries. Their rules and calculation details are not fully documented, so dashboard quality displays should identify them as reported figures.
- The workbook does not define the meaning of `MD`, nor does it establish the unit or interpretation of every numeric field beyond labels that include units.

## Suggested implementation checklist

- [ ] Keep the three subject areas on separate pages or isolated page-level data sources.
- [ ] Display source workbook name/version and last dashboard refresh date.
- [ ] Show aggregation method and units beside every derived KPI.
- [ ] Include missingness and coverage notes wherever filters can exclude incomplete records.
- [ ] Validate displayed totals and date ranges against the workbook after each refresh.
- [ ] Obtain and document source provenance, measure definitions, and cleaning rules before using the dashboard for operational or policy decisions.
