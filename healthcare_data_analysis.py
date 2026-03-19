import pandas as pd

#Load dataset
df = pd.read_csv('healthcare_dataset.csv')

#Basic overview
print(df.shape)
print(df.head())
print(df.isnull().sum())
print(df.duplicated().sum())

#Drop duplicates
df = df.drop_duplicates()

#comfirmed they are removed
print(df.duplicated().sum())
print(df.shape)

#Fix inconsistent name casting
df['Name'] = df['Name'].str.title()

#Verify
print(df['Name'].head(10))

#Check how many negative billing values exist
print("Negative billing count",(df['Billing Amount']< 0).sum())

# Remove negative billing amounts(they are bad data)
df = df[df['Billing Amount'] > 0]

# Round billing amount to 2 decimal places
df['Billing Amount'] = df['Billing Amount'].round(2)

# confirmation
print("Remaining rows :", df.shape[0])
print("Min billing:", df['Billing Amount'].min())

#Save cleaned dataset
df.to_csv('healthcare_cleaned.csv', index=False)
print("File saved sucessfully!")