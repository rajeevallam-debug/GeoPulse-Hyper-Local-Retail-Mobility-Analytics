"""Preprocessing module and workbook contract checks."""
import unittest

from test_data_validation import BUSINESS_COLUMNS, MOBILITY_COLUMNS, PEDESTRIAN_COLUMNS


class PreprocessingTests(unittest.TestCase):
    def test_cleaning_module_is_importable(self):
        try:
            from src import data_cleaning  # noqa: F401
        except ImportError as exc:
            self.fail(f"Could not import src.data_cleaning: {exc}")

    def test_workbook_inputs_have_distinct_schemas(self):
        schemas = (BUSINESS_COLUMNS, MOBILITY_COLUMNS, PEDESTRIAN_COLUMNS)
        self.assertEqual(len({tuple(schema) for schema in schemas}), 3)

    def test_time_series_columns_are_available_for_cleaning(self):
        self.assertIn("Timestamp", MOBILITY_COLUMNS)
        self.assertIn("May07_AM", PEDESTRIAN_COLUMNS)
        self.assertIn("May26_PM", PEDESTRIAN_COLUMNS)


if __name__ == "__main__":
    unittest.main()
