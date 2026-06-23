query 90110 "Vendor Ledger Amt By Group"
{
    Caption = 'Vendor Ledger Amount By Posting Group';
    QueryType = Normal;

    elements
    {
        dataitem(Vendor; Vendor)
        {
            column(Vendor_No; "No.")
            {
            }
            column(Vendor_Name; Name)
            {
            }
            column(Vendor_Posting_Group; "Vendor Posting Group")
            {
            }
            filter(Vendor_Posting_Group_Filter; "Vendor Posting Group")
            {
            }

            dataitem(Detailed_Vendor_Ledg_Entry; "Detailed Vendor Ledg. Entry")
            {
                DataItemLink = "Vendor No." = Vendor."No.";
                SqlJoinType = InnerJoin;

                column(Entry_Type; "Entry Type")
                {
                }
                column(Total_Amount_LCY; "Amount (LCY)")
                {
                    Method = Sum;
                }
                filter(Posting_Date_Filter; "Posting Date")
                {
                }
                filter(Entry_Type_Filter; "Entry Type")
                {
                }
            }
        }
    }
}
