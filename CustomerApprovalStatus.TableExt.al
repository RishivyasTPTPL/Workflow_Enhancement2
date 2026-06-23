tableextension 90101 "Customer Approval Status Ext" extends Customer
{
    fields
    {
        field(90100; "Approval Status"; Enum "Customer Approval Status")
        {
            Caption = 'Approval Status';
            DataClassification = CustomerContent;
            InitValue = Open;
        }
    }
}
