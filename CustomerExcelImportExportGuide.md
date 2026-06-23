# Customer Excel Import/Export XMLport

Object added: `xmlport 90105 "Customer Excel Import Export"`.

This XMLport uses `Format = VariableText`, so the exported file is a CSV file that opens in Excel. Business Central XMLports do not create a native `.xlsx` workbook; CSV is the import/export format used here.

## Actions Added To Customer Card

- `Export Customer`: exports the selected Customer Card record.
- `Import Customers`: imports customers from a CSV file and updates existing customers when `"No."` already exists.

## CSV Column Order

Do not add a header row when importing. The columns must be in this exact order:

1. No.
2. Name
3. Address
4. City
5. Post Code
6. Phone No.
7. E-Mail
8. Approval Status

Example row:

```csv
"C00010","Contoso Retail","100 Market Street","Seattle","98052","425-555-0100","buyer@contoso.com","Open"
```

## Important Properties

- `Direction = Both`: same XMLport supports import and export.
- `Format = VariableText`: creates CSV-style text for Excel.
- `FieldSeparator = ','`: separates columns with comma.
- `FieldDelimiter = '"'`: wraps field values in double quotes.
- `TextEncoding = UTF8`: supports modern text encoding.
- `UseRequestPage = false`: action runs directly.
- `DefaultFieldsValidation = true`: imported field values call normal field validation.
- `AutoSave = true`: imported records are saved automatically.
- `AutoUpdate = true`: existing customers with the same `"No."` are updated.
- `AutoReplace = false`: existing records are not fully replaced or reset.

## Trigger Sequence

Export sequence:

1. `OnInitXmlPort`
2. `OnPreXmlPort`
3. `OnPreXmlItem`
4. `OnAfterGetRecord`
5. `OnBeforePassField` for field elements
6. `OnBeforePassVariable` for text elements
7. `OnPostXmlPort`

Import sequence:

1. `OnInitXmlPort`
2. `OnPreXmlPort`
3. `OnAfterInitRecord`
4. `OnAfterAssignField` for field elements
5. `OnAfterAssignVariable` for text elements
6. `OnBeforeInsertRecord` and `OnAfterInsertRecord` for new records
7. `OnBeforeModifyRecord` and `OnAfterModifyRecord` for existing records when `AutoUpdate = true`
8. `OnPostXmlPort`

Notes from Microsoft Learn: `OnBeforePassField` and `OnBeforePassVariable` are export triggers, while `OnAfterAssignField`, `OnAfterAssignVariable`, `OnBeforeInsertRecord`, `OnAfterInsertRecord`, `OnBeforeModifyRecord`, and `OnAfterModifyRecord` are import triggers.
