"""Import and input-schema checks for GeoPulse analysis modules."""
import unittest

from test_data_validation import BUSINESS_COLUMNS, MOBILITY_COLUMNS, PEDESTRIAN_COLUMNS


class AnalysisModuleTests(unittest.TestCase):
    def test_geospatial_analysis_module_is_importable(self):
        try:
            from src import geospatial_analysis  # noqa: F401
        except ImportError as exc:
            self.fail(f"Could not import src.geospatial_analysis: {exc}")

    def test_mobility_analysis_module_is_importable(self):
        try:
            from src import mobility_analysis  # noqa: F401
        except ImportError as exc:
            self.fail(f"Could not import src.mobility_analysis: {exc}")

    def test_pedestrian_analysis_module_is_importable(self):
        try:
            from src import pedestrian_analysis  # noqa: F401
        except ImportError as exc:
            self.fail(f"Could not import src.pedestrian_analysis: {exc}")

    def test_analysis_fields_cover_all_three_datasets(self):
        self.assertTrue({"Borough", "Latitude", "Longitude"}.issubset(BUSINESS_COLUMNS))
        self.assertTrue({"Vehicle_Count", "Traffic_Speed_kmh", "Traffic_Condition"}.issubset(MOBILITY_COLUMNS))
        self.assertTrue({"Borough", "Street_Nam", "May07_AM"}.issubset(PEDESTRIAN_COLUMNS))


if __name__ == "__main__":
    unittest.main()
