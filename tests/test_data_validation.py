"""Workbook schema checks for the GeoPulse validation layer."""
import unittest


BUSINESS_COLUMNS = [
    "Business Name", "City", "ZIP Code", "Borough", "Community Board",
    "Council District", "BIN", "BBL", "Census Tract (2010)", "Latitude", "Longitude",
]
MOBILITY_COLUMNS = [
    "Timestamp", "Latitude", "Longitude", "Vehicle_Count", "Traffic_Speed_kmh",
    "Road_Occupancy_%", "Traffic_Light_State", "Weather_Condition", "Accident_Report",
    "Sentiment_Score", "Ride_Sharing_Demand", "Parking_Availability",
    "Emission_Levels_g_km", "Energy_Consumption_L_h", "Traffic_Condition",
]
PEDESTRIAN_COLUMNS = [
    "the_geom", "OBJECTID", "Loc", "Borough", "Street_Nam", "From_Stree", "To_Street", "Iex",
    "May07_AM", "May07_PM", "May07_MD", "Sept07_AM", "Sept07_PM", "Sept07_MD",
    "May08_AM", "May08_PM", "May08_MD", "Sept08_AM", "Sept08_PM", "Sept08_MD",
    "May09_AM", "May09_PM", "May09_MD", "Sept09_AM", "Sept09_PM", "Sept09_MD",
    "May10_AM", "May10_PM", "May10_MD", "Sept10_AM", "Sept10_PM", "Sept10_MD",
    "May11_AM", "May11_PM", "May11_MD", "Sept11_AM", "Sept11_PM", "Sept11_MD",
    "May12_AM", "May12_PM", "May12_MD", "Sept12_AM", "Sept12_PM", "Sept12_MD",
    "May13_AM", "May13_PM", "May13_MD", "Sept13_AM", "Sept13_PM", "Sept13_MD",
    "May14_AM", "May14_PM", "May14_MD", "Sept14_AM", "Sept14_PM", "Sept14_MD",
    "May15_AM", "May15_PM", "May15_MD", "Sept15_AM", "Sept15_PM", "Sept15_MD",
    "May16_AM", "May16_PM", "May16_MD", "Sept16_AM", "Sept16_PM", "Sept16_MD",
    "May17_AM", "May17_PM", "May17_MD", "Sept17_AM", "Sept17_PM", "Sept17_MD",
    "May18_AM", "May18_PM", "May18_MD", "Sept18_AM", "Sept18_PM", "Sept18_MD",
    "May19_AM", "May19_PM", "May19_MD", "Oct20_AM", "Oct20_PM", "Oct20_MD",
    "May21_AM", "May21_PM", "May21_MD", "Oct21_AM", "Oct21_PM", "Oct21_MD",
    "May22_AM", "May22_PM", "May22_MD", "Oct22_AM", "Oct22_PM", "Oct22_MD",
    "May23_AM", "May23_PM", "May23_MD", "Oct23_AM", "Oct23_PM", "Oct23_MD",
    "June24_AM", "June24_PM", "June24_MD", "Oct24_AM", "Oct24_PM", "Oct24_MD",
    "May25_AM", "May25_PM", "May25_MD", "Oct25_AM", "Oct25_PM", "Oct25_MD",
    "May26_AM", "May26_MD", "May26_PM",
]


class WorkbookSchemaTests(unittest.TestCase):
    def test_business_required_fields_are_unique(self):
        self.assertEqual(len(BUSINESS_COLUMNS), len(set(BUSINESS_COLUMNS)))
        self.assertTrue({"Business Name", "Borough", "Latitude", "Longitude"}.issubset(BUSINESS_COLUMNS))

    def test_mobility_required_fields_are_unique(self):
        self.assertEqual(len(MOBILITY_COLUMNS), len(set(MOBILITY_COLUMNS)))
        self.assertTrue({"Timestamp", "Vehicle_Count", "Traffic_Speed_kmh", "Traffic_Condition"}.issubset(MOBILITY_COLUMNS))

    def test_pedestrian_fields_include_location_and_survey_periods(self):
        self.assertEqual(len(PEDESTRIAN_COLUMNS), len(set(PEDESTRIAN_COLUMNS)))
        self.assertTrue({"Borough", "Street_Nam", "May07_AM", "May26_PM"}.issubset(PEDESTRIAN_COLUMNS))

    def test_validation_module_is_importable(self):
        try:
            from src import data_validation  # noqa: F401
        except ImportError as exc:
            self.fail(f"Could not import src.data_validation: {exc}")


if __name__ == "__main__":
    unittest.main()
