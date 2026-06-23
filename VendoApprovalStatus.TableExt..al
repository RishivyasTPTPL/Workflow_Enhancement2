tableextension 90110 "Vendor Approval Status Ext" extends Vendor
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
