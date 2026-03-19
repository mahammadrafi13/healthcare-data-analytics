import pandas as pd
from sqlalchemy import create_engine

# Load cleaned data
df = pd.read_csv('healthcare_cleaned.csv')

# Connect to MySQL
engine = create_engine('mysql+mysqlconnector://root:1234@localhost/healthcare_db')

# Import data into MySQL
df.to_sql('patients', con=engine, if_exists='replace', index=False)

print("Data imported successfully!")
print("TOtal rows:", len(df))