report 90104 "Sales Order Doc Report"
{
    ApplicationArea = All;
    Caption = 'Sales Order Doc Report';
    UsageCategory = ReportsAndAnalysis;
    WordLayout = 'SRC/Layout/SalesOrder.Docx';
    DefaultLayout = Word;
    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {
            column(No; "No.")
            {
            }
            column(BilltoName; "Bill-to Name")
            {
            }
            column(SelltoCustomerNo; "Sell-to Customer No.")
            {
            }
            column(BilltoCustomerNo; "Bill-to Customer No.")
            {
            }
            column(BilltoAddress; "Bill-to Address")
            {
            }
            column(BilltoAddress2; "Bill-to Address 2")
            {
            }
            column(BilltoName2; "Bill-to Name 2")
            {
            }
            column(BilltoCity; "Bill-to City")
            {
            }
            column(BilltoContact; "Bill-to Contact")
            {
            }
            column(ShiptoCode; "Ship-to Code")
            {
            }
            column(ShiptoName; "Ship-to Name")
            {
            }
            column(ShiptoCity; "Ship-to City")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(OrderDate; "Order Date")
            {
            }
            column(ShipmentDate; "Shipment Date")
            {
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
}
