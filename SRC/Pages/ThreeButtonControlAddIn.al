controladdin "Three Button ControlAddIn"
{
    StartupScript = 'SRC/Scripts/ThreeButtonControl.js';

    RequestedHeight = 900;
    RequestedWidth = 320;
    HorizontalStretch = true;

    event FirstButtonClicked();
    event SecondButtonClicked();
    event ThirdButtonClicked();
    event TTEntryButtonClicked();
    event ShowTTEntriesButtonClicked();
    event SubmitTTEntry(TTEntryJson: Text);

    procedure ShowSalesOrders(SalesOrdersJson: Text);
    procedure ShowPurchaseOrders(PurchaseOrdersJson: Text);
    procedure ShowTransferOrders(TransferOrdersJson: Text);
    procedure ShowTTEntryForm();
    procedure ShowTTEntries(TTEntriesJson: Text);
}
