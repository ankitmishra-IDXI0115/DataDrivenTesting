import openpyxl
from robot.api.deco import keyword
import random
from datetime import datetime, timedelta


@keyword("Fetch Testdata By Id")
def fetch_testdata_by_id(excel_file_path, sheet_name, tc_id):
    try:
        wb = openpyxl.load_workbook(excel_file_path)
        ws = wb[sheet_name]

        headers = [cell.value for cell in ws[1]]
        tc_id_column_index = None

        # Find TC_ID column
        for idx, header in enumerate(headers, start=1):
            if header and str(header).upper() in ['TC_ID', 'TEST_ID', '${TC_ID}', '${TEST_ID}']:
                tc_id_column_index = idx
                break

        if tc_id_column_index is None:
            raise ValueError(f"TC_ID column not found in Excel headers: {headers}")

        test_data = {}

        for row in ws.iter_rows(min_row=2, values_only=False):
            if row[tc_id_column_index - 1].value == tc_id:

                for col_idx, header in enumerate(headers, start=1):
                    if not header:
                        continue

                    clean_header = str(header).replace('${', '').replace('}', '').strip()
                    value = row[col_idx - 1].value

                    # DATE FORMAT FIX
                    if isinstance(value, datetime):
                        test_data[clean_header] = value.strftime('%a %b %d %Y')

                    # Handle comma-separated values
                    elif isinstance(value, str) and ',' in value:
                        test_data[clean_header] = [item.strip() for item in value.split(',')]

                    else:
                        test_data[clean_header] = value

                break

        if not test_data:
            raise ValueError(f"Test Case ID '{tc_id}' not found in Excel file")

        wb.close()
        return test_data

    except Exception as e:
        raise Exception(f"Error fetching test data for TC_ID '{tc_id}': {str(e)}")


@keyword("Create Dict With Dot Access")
def create_dict_with_dot_access(data_dict):
    """Convert dictionary to object with dot notation access for Robot Framework"""
    class DotDict:
        def __init__(self, d):
            for key, value in d.items():
                setattr(self, key, value)

        def __getitem__(self, key):
            return getattr(self, key)

        def __str__(self):
            return str(self.__dict__)

    return DotDict(data_dict)


@keyword("Generate Random Future Date")
def generate_random_future_date():
    """
    Generates a random date between tomorrow and the next 60 days
    Format: 'Mon Feb 09 2026'
    """
    today = datetime.today()
    random_days = random.randint(1, 60)
    future_date = today + timedelta(days=random_days)

    return future_date.strftime('%a %b %d %Y')
