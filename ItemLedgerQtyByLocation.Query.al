query 90109 "Item Ledger Qty By Location"
{
    Caption = 'Item Ledger Qty By Location';
    QueryType = Normal;

    elements
    {
        dataitem(Item; Item)
        {
            column(Item_No; "No.")
            {
            }
            column(Item_Description; Description)
            {
            }
            column(Base_Unit_Of_Measure; "Base Unit of Measure")
            {
            }
            filter(Item_Category_Filter; "Item Category Code")
            {
            }

            dataitem(Item_Ledger_Entry; "Item Ledger Entry")
            {
                DataItemLink = "Item No." = Item."No.";
                SqlJoinType = InnerJoin;

                column(Location_Code; "Location Code")
                {
                }
                column(Total_Quantity; Quantity)
                {
                    Method = Sum;
                }
                column(Total_Remaining_Quantity; "Remaining Quantity")
                {
                    Method = Sum;
                }
                filter(Posting_Date_Filter; "Posting Date")
                {
                }
                filter(Location_Filter; "Location Code")
                {
                }
            }
        }
    }
}
