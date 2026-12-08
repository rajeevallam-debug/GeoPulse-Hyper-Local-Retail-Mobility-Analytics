# Dataset documentation

## Workbook structure

| Worksheet | Role | Shape excluding header |
|---|---|---:|
| `Businesses_dataset_20261111` | Business names and geographic/admin fields | 65,456 × 11 |
| `smart_mobility_dataset` | Timestamp, coordinates, and mobility-related measurements/labels | 5,000 × 15 |
| `Bi-Annual_Pedestrian_Counts_202` | Location descriptors and period-specific count fields | 114 × 119 |
| `DQ_Summary` | Original/cleaned row totals, removed rows, missing-cell totals, duplicate totals | 3 × 9 |
| `Field_Quality` | Per-field missing counts/percentages, inferred type labels, unique counts | 145 records |
| `DQ_Findings` | Recorded missingness/duplicate findings and recommendations | 68 records |

## Observed data profiles

### Businesses

Fields include `Business Name`, `City`, `ZIP Code`, `Borough`, community board and council district identifiers, `BIN`, `BBL`, `Census Tract (2010)`, and latitude/longitude. Example values include `AR KLEAN LLC`, `NEW YORK`, borough `Manhattan`, ZIP `10016`, and coordinates `40.74437, -73.980837`. The quality tab reports 65,456 retained rows, 8,815 rows removed, and 8,814 duplicate rows removed; all exact duplicates are reported removed. Ten fields contain missing values; `Business Name` has none. Borough and administrative/location fields have substantial missingness.

### Smart mobility

Fields include `Timestamp`, coordinates, `Vehicle_Count`, `Traffic_Speed_kmh`, `Road_Occupancy_%`, traffic-light/weather labels, `Accident_Report`, `Sentiment_Score`, ride-sharing demand, parking availability, emissions, energy consumption, and `Traffic_Condition`. Example categories include traffic light `Yellow`, weather `Clear`, traffic condition `High`; example measurements include speed about 49.89 and occupancy about 82.65. All 5,000 rows have zero missing values according to `Field_Quality`. The timestamp cells are numeric Excel serial values with a datetime style/type indicated in the quality tab.

### Pedestrian counts

This sheet has geometry text, object/location IDs, borough/street descriptors, an `Iex` field, then repeated survey-period fields named by month/year and time band (for example `May07_AM`, `May07_PM`, `May07_MD`). Examples include `POINT (-73.90459 40.87920)`, borough `Bronx`, and numeric count-like values. There are 114 locations. Quality summary reports 360 missing cells before and after cleaning. The most prominent block is 64 missing values in each of `May19_AM`, `May19_PM`, and `May19_MD`; `Oct20` fields have 19–24 missing values each. `To_Street` has 18 missing values.

## Interpretation cautions

Column names suggest units and concepts, but definitions, collection instruments, category codebooks, and validation ranges are not provided. Treat labels such as `Iex`, `MD`, `Sentiment_Score`, `Accident_Report`, and `Traffic_Condition` as literal field names until source documentation confirms their meaning.
