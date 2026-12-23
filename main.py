
import csv
from pathlib import Path
from datetime import datetime

from fastapi import FastAPI, HTTPException

app = FastAPI()

# Find the DATA folder inside PopCafe
DATA_FOLDER = (
    Path(__file__).resolve().parent
    / "PopCafe"
    / "DATA"
)


def read_sales_csv(filename, product_columns):

    file_path = DATA_FOLDER / filename

    try:
        with open(file_path, "r", newline="", encoding="utf-8-sig") as file:

            reader = csv.reader(file)

            # Skip the first header row
            next(reader)

            # Read the second row containing product names
            headers = next(reader)

            # The first column is the date
            headers[0] = "Date"

            sales_data = []

            for row in reader:

                # Ignore empty rows
                if not row or not any(row):
                    continue

                # Match each value with its column name
                record = dict(zip(headers, row))

                # Convert date from DD/MM/YYYY to YYYY-MM-DD
                date = datetime.strptime(
                    record["Date"], "%d/%m/%Y"
                ).date()

                sale = {
                    "date": date.isoformat()
                }

                # Convert product quantities into integers
                for csv_name, api_name in product_columns.items():
                    sale[api_name] = int(record[csv_name])

                sales_data.append(sale)

            return sales_data

    except FileNotFoundError:
        raise HTTPException(
            status_code=500,
            detail=f"CSV file not found: {filename}"
        )

    except (ValueError, KeyError, StopIteration):
        raise HTTPException(
            status_code=500,
            detail=f"Could not read or process CSV file: {filename}"
        )


@app.get("/")
def home():
    return {
        "message": "Pink Cafe Backend is running!"
    }


@app.get("/api/coffee")
def get_coffee_sales():

    return read_sales_csv(
        "Pink CoffeeSales March - Oct 2025.csv",
        {
            "Cappuccino": "cappuccino",
            "Americano": "americano",
            "Esspreso ": "espresso",
            "Mocha": "mocha"
        }
    )


@app.get("/api/croissant")
def get_croissant_sales():

    return read_sales_csv(
        "Pink Croissant Sales March - Oct 2025.csv",
        {
            "Croissant": "croissant",
            "Pain aux raisins": "pain_aux_raisins",
            "salmon salad bagel": "salmon_salad_bagel",
            "New Yorker bagel": "new_yorker_bagel"
        }
    )
