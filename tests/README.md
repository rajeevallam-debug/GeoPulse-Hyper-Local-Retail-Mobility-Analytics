# GeoPulse tests

This folder contains focused checks for the GeoPulse data pipeline:

- `test_data_validation.py` checks the workbook's three analysis sheets and their required fields.
- `test_preprocessing.py` checks that the cleaning module can be imported and preserves the expected input schemas.
- `test_analysis.py` checks that the analysis modules can be imported and that the workbook's analysis fields are represented.

## Workbook schema covered

- `Businesses_dataset_20261111`: Business Name, City, ZIP Code, Borough, Community Board, Council District, BIN, BBL, Census Tract (2010), Latitude, Longitude.
- `smart_mobility_dataset`: Timestamp, Latitude, Longitude, Vehicle_Count, Traffic_Speed_kmh, Road_Occupancy_%, Traffic_Light_State, Weather_Condition, Accident_Report, Sentiment_Score, Ride_Sharing_Demand, Parking_Availability, Emission_Levels_g_km, Energy_Consumption_L_h, Traffic_Condition.
- `Bi-Annual_Pedestrian_Counts_202`: location fields (`the_geom`, `OBJECTID`, `Loc`, `Borough`, `Street_Nam`, `From_Stree`, `To_Street`, `Iex`) and the survey count fields (`May07_AM` through `May26_PM`). The workbook's exact, complete list is encoded in the test.

## Running

From the project root, run:

```bash
python -m unittest discover -s tests -v
```

The tests expect the project package to be named `src` and to contain the documented modules `data_validation`, `data_cleaning`, `geospatial_analysis`, `mobility_analysis`, and `pedestrian_analysis`.

**Compatibility note:** The source files were not present in the supplied workspace, and the referenced conversation only describes module names, not exported function names or signatures. These tests therefore check the concrete workbook schema and module availability without inventing calls to unknown APIs. Once those source files are added, API-level behavior tests can be added against their real public functions.
