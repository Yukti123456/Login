import pandas as pd

def validate_marks(excel_file):
    df = pd.read_excel(excel_file)
    return df["Marks"][0] > 80




