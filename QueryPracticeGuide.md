# AL Query Practice Objects

Three query objects were added for practice.

A runner codeunit was also added:

```al
codeunit 90111 "Query Practice Runner"
```

It shows how to call `.Open()`, `.Read()`, `.Close()`, and `.SetFilter()` from AL code.

## 1. Customer Sales Orders By City

Object:

```al
query 90108 "Customer Sales Orders By City"
```

Scenario:

Customer master data joined with sales headers.

Practice points:

- Parent/child dataitems
- `LeftOuterJoin`
- `DataItemLink`
- `Count`
- Filters on city, document type, and order date

Use it to answer questions like:

```text
How many sales documents exist for customers in each city?
```

## 2. Item Ledger Qty By Location

Object:

```al
query 90109 "Item Ledger Qty By Location"
```

Scenario:

Items joined with item ledger entries.

Practice points:

- `InnerJoin`
- Sum quantity fields
- Filters by item category, location, and posting date
- Inventory-style reporting

Use it to answer questions like:

```text
What is the total quantity and remaining quantity by item and location?
```

## 3. Vendor Ledger Amount By Posting Group

Object:

```al
query 90110 "Vendor Ledger Amt By Group"
```

Scenario:

Vendors joined with detailed vendor ledger entries.

Practice points:

- Vendor ledger reporting
- Sum `"Amount (LCY)"`
- Filter by vendor posting group, posting date, and entry type
- Financial data grouping

Use it to answer questions like:

```text
What is the vendor ledger amount by vendor posting group and entry type?
```

## Basic AL Query Pattern

```al
query 50100 "My Practice Query"
{
    QueryType = Normal;

    elements
    {
        dataitem(Customer; Customer)
        {
            column(Customer_No; "No.")
            {
            }

            dataitem(Sales_Header; "Sales Header")
            {
                DataItemLink = "Sell-to Customer No." = Customer."No.";
                SqlJoinType = InnerJoin;

                column(Document_Count; "No.")
                {
                    Method = Count;
                }
            }
        }
    }
}
```

## Reading A Query In AL

```al
var
    CustomerSalesOrdersByCity: Query "Customer Sales Orders By City";
    SalesHeader: Record "Sales Header";
begin
    SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
    CustomerSalesOrdersByCity.SetFilter(Document_Type_Filter, '%1', SalesHeader."Document Type");
    CustomerSalesOrdersByCity.Open();

    while CustomerSalesOrdersByCity.Read() do begin
        // Use query columns here, for example:
        // CustomerSalesOrdersByCity.Customer_No
        // CustomerSalesOrdersByCity.Sales_Order_Count
    end;

    CustomerSalesOrdersByCity.Close();
end;
```

## Join Types To Practice

- `InnerJoin`: returns only matching records from both tables.
- `LeftOuterJoin`: returns all parent records, even when child records do not exist.

## Methods To Practice

- `Count`: counts records.
- `Sum`: totals numeric values.
- `Average`, `Min`, and `Max`: useful for other reporting examples.
