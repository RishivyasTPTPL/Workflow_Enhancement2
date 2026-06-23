query 90108 "Customer Sales Orders By City"
{
    Caption = 'Customer Sales Orders By City';
    QueryType = Normal;

    elements
    {
        dataitem(Customer; Customer)
        {
            column(Customer_No; "No.")
            {
            }
            column(Customer_Name; Name)
            {
            }
            column(City; City)
            {
            }
            filter(Customer_City_Filter; City)
            {
            }

            dataitem(Sales_Header; "Sales Header")
            {
                DataItemLink = "Sell-to Customer No." = Customer."No.";
                SqlJoinType = LeftOuterJoin;

                column(Document_Type; "Document Type")
                {
                }
                column(Sales_Order_Count; "No.")
                {
                }
                filter(Document_Type_Filter; "Document Type")
                {
                }
                filter(Order_Date_Filter; "Order Date")
                {
                }
            }
        }
    }
}
