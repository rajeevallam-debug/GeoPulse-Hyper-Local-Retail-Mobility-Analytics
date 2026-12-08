# Data dictionary

Types, missingness, and distinct-value counts below are copied from the workbook’s `Field_Quality` sheet. Descriptions are intentionally cautious and based on column names only. Missing percentage precision follows the workbook.

## `Businesses_dataset_20261111`

| Field | Workbook type | Missing | Missing % | Unique | Name-based description / note |
|---|---|---:|---:|---:|---|
| `Business Name` | object | 0 | 0% | 61064 | Text/category as represented in the workbook; no codebook supplied. |
| `City` | object | 14 | 0.02% | 2150 | Text/category as represented in the workbook; no codebook supplied. |
| `ZIP Code` | float64 | 129 | 0.2% | 3408 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `Borough` | object | 21289 | 32.52% | 6 | Text/category as represented in the workbook; no codebook supplied. |
| `Community Board` | float64 | 25523 | 38.99% | 67 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `Council District` | float64 | 25552 | 39.04% | 51 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `BIN` | float64 | 26372 | 40.29% | 28771 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `BBL` | float64 | 26372 | 40.29% | 28669 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `Census Tract (2010)` | float64 | 25553 | 39.04% | 1296 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `Latitude` | float64 | 24181 | 36.94% | 20015 | Coordinate component; coordinate reference system is not specified. |
| `Longitude` | float64 | 24181 | 36.94% | 30907 | Coordinate component; coordinate reference system is not specified. |

## `smart_mobility_dataset`

| Field | Workbook type | Missing | Missing % | Unique | Name-based description / note |
|---|---|---:|---:|---:|---|
| `Timestamp` | datetime64[ns] | 0 | 0% | 5000 | Time value; timezone and source semantics are not stated. |
| `Latitude` | float64 | 0 | 0% | 5000 | Coordinate component; coordinate reference system is not specified. |
| `Longitude` | float64 | 0 | 0% | 5000 | Coordinate component; coordinate reference system is not specified. |
| `Vehicle_Count` | int64 | 0 | 0% | 290 | Field name only; workbook gives no formal definition. |
| `Traffic_Speed_kmh` | float64 | 0 | 0% | 5000 | Field name only; workbook gives no formal definition. |
| `Road_Occupancy_%` | float64 | 0 | 0% | 5000 | Field name only; workbook gives no formal definition. |
| `Traffic_Light_State` | object | 0 | 0% | 3 | Text/category as represented in the workbook; no codebook supplied. |
| `Weather_Condition` | object | 0 | 0% | 4 | Text/category as represented in the workbook; no codebook supplied. |
| `Accident_Report` | int64 | 0 | 0% | 2 | Field name only; workbook gives no formal definition. |
| `Sentiment_Score` | float64 | 0 | 0% | 5000 | Field name only; workbook gives no formal definition. |
| `Ride_Sharing_Demand` | int64 | 0 | 0% | 99 | Field name only; workbook gives no formal definition. |
| `Parking_Availability` | int64 | 0 | 0% | 50 | Field name only; workbook gives no formal definition. |
| `Emission_Levels_g_km` | float64 | 0 | 0% | 5000 | Field name only; workbook gives no formal definition. |
| `Energy_Consumption_L_h` | float64 | 0 | 0% | 5000 | Field name only; workbook gives no formal definition. |
| `Traffic_Condition` | object | 0 | 0% | 3 | Text/category as represented in the workbook; no codebook supplied. |

## `Bi-Annual_Pedestrian_Counts_202`

| Field | Workbook type | Missing | Missing % | Unique | Name-based description / note |
|---|---|---:|---:|---:|---|
| `the_geom` | object | 0 | 0% | 114 | Geometry text; examples use WKT-like POINT notation. |
| `OBJECTID` | int64 | 0 | 0% | 114 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `Loc` | int64 | 0 | 0% | 114 | Identifier/geographic code suggested by field name; preserve as identifier where appropriate. |
| `Borough` | object | 0 | 0% | 7 | Text/category as represented in the workbook; no codebook supplied. |
| `Street_Nam` | object | 0 | 0% | 95 | Text/category as represented in the workbook; no codebook supplied. |
| `From_Stree` | object | 0 | 0% | 86 | Text/category as represented in the workbook; no codebook supplied. |
| `To_Street` | object | 18 | 15.79% | 82 | Text/category as represented in the workbook; no codebook supplied. |
| `Iex` | object | 0 | 0% | 2 | Field name only; workbook gives no formal definition. |
| `May07_AM` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May07_PM` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May07_MD` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept07_AM` | float64 | 1 | 0.88% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept07_PM` | float64 | 1 | 0.88% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept07_MD` | float64 | 1 | 0.88% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May08_AM` | float64 | 1 | 0.88% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May08_PM` | float64 | 1 | 0.88% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May08_MD` | float64 | 1 | 0.88% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept08_AM` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept08_PM` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept08_MD` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May09_AM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May09_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May09_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept09_AM` | float64 | 1 | 0.88% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept09_PM` | float64 | 1 | 0.88% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept09_MD` | float64 | 1 | 0.88% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May10_AM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May10_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May10_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept10_AM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept10_PM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept10_MD` | int64 | 0 | 0% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May11_AM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May11_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May11_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept11_AM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept11_PM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept11_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May12_AM` | int64 | 0 | 0% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May12_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May12_MD` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept12_AM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept12_PM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept12_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May13_AM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May13_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May13_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept13_AM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept13_PM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept13_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May14_AM` | int64 | 0 | 0% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May14_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May14_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept14_AM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept14_PM` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept14_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May15_AM` | int64 | 0 | 0% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May15_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May15_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept15_AM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept15_PM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept15_MD` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May16_AM` | int64 | 0 | 0% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May16_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May16_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept16_AM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept16_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept16_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May17_AM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May17_PM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May17_MD` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept17_AM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept17_PM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept17_MD` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May18_AM` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May18_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May18_MD` | int64 | 0 | 0% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept18_AM` | int64 | 0 | 0% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept18_PM` | int64 | 0 | 0% | 114 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Sept18_MD` | int64 | 0 | 0% | 113 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May19_AM` | float64 | 64 | 56.14% | 49 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May19_PM` | float64 | 64 | 56.14% | 49 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May19_MD` | float64 | 64 | 56.14% | 50 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct20_AM` | float64 | 19 | 16.67% | 91 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct20_PM` | float64 | 20 | 17.54% | 93 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct20_MD` | float64 | 24 | 21.05% | 89 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May21_AM` | float64 | 1 | 0.88% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May21_PM` | float64 | 1 | 0.88% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May21_MD` | float64 | 1 | 0.88% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct21_AM` | float64 | 2 | 1.75% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct21_PM` | float64 | 2 | 1.75% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct21_MD` | float64 | 2 | 1.75% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May22_AM` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May22_PM` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May22_MD` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct22_AM` | float64 | 3 | 2.63% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct22_PM` | float64 | 4 | 3.51% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct22_MD` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May23_AM` | float64 | 2 | 1.75% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May23_PM` | float64 | 2 | 1.75% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May23_MD` | float64 | 2 | 1.75% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct23_AM` | float64 | 3 | 2.63% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct23_PM` | float64 | 3 | 2.63% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct23_MD` | float64 | 3 | 2.63% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `June24_AM` | float64 | 2 | 1.75% | 107 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `June24_PM` | float64 | 2 | 1.75% | 109 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `June24_MD` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct24_AM` | float64 | 2 | 1.75% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct24_PM` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct24_MD` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May25_AM` | float64 | 2 | 1.75% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May25_PM` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May25_MD` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct25_AM` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct25_PM` | float64 | 2 | 1.75% | 112 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `Oct25_MD` | float64 | 2 | 1.75% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May26_AM` | float64 | 1 | 0.88% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May26_MD` | float64 | 1 | 0.88% | 110 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |
| `May26_PM` | float64 | 1 | 0.88% | 111 | Period/time-band field; likely count value from its name, but units and time-band definitions are undocumented. |

## General type notes

`Field_Quality` reports pandas-style type labels. Excel storage types and downstream inferred types may differ; codes such as ZIP, BIN, BBL, and district identifiers are numeric in the quality report but may be better handled as strings to preserve identifier semantics. The workbook does not define units or validation ranges beyond unit-like names (for example `Traffic_Speed_kmh`).
