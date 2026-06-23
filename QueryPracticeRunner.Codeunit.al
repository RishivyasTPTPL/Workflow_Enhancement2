codeunit 90111 "Query Practice Runner"
{

    procedure ShowCustomerSalesOrdersByCity()
    var
        CustomerSalesOrdersByCity: Query "Customer Sales Orders By City";
        SalesHeader: Record "Sales Header";
        RowCount: Integer;
    begin
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        CustomerSalesOrdersByCity.SetFilter(Document_Type_Filter, '%1', SalesHeader."Document Type");
        CustomerSalesOrdersByCity.Open();

        while CustomerSalesOrdersByCity.Read() do
            RowCount += 1;

        CustomerSalesOrdersByCity.Close();
        Message(QueryRowsReadMsg, 'Customer Sales Orders By City', RowCount);
    end;

    procedure ShowItemLedgerQtyByLocation()
    var
        ItemLedgerQtyByLocation: Query "Item Ledger Qty By Location";
        RowCount: Integer;
    begin
        ItemLedgerQtyByLocation.Open();

        while ItemLedgerQtyByLocation.Read() do
            RowCount += 1;

        ItemLedgerQtyByLocation.Close();
        Message(QueryRowsReadMsg, 'Item Ledger Qty By Location', RowCount);
    end;

    procedure ShowVendorLedgerAmountByPostingGroup()
    var
        VendorLedgerAmountByPostingGroup: Query "Vendor Ledger Amt By Group";
        RowCount: Integer;
    begin
        VendorLedgerAmountByPostingGroup.Open();

        while VendorLedgerAmountByPostingGroup.Read() do
            RowCount += 1;

        VendorLedgerAmountByPostingGroup.Close();
        Message(QueryRowsReadMsg, 'Vendor Ledger Amt By Group', RowCount);
    end;

    var
        QueryRowsReadMsg: Label 'Query %1 read %2 rows.';
}
