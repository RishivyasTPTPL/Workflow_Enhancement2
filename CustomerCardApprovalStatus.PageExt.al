pageextension 90103 "Customer Card Approval Ext" extends "Customer Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("Approval Status"; Rec."Approval Status")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the approval status for the customer.';
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            group("Customer Excel")
            {
                Caption = 'Customer Excel';
                action(ExportCustomerExcel)
                {
                    ApplicationArea = All;
                    Caption = 'Export Customer';
                    Image = Export;
                    ToolTip = 'Export the selected customer to an Excel-friendly CSV file.';

                    trigger OnAction()
                    var
                        Customer: Record Customer;
                    begin
                        Customer := Rec;
                        Customer.SetRecFilter();
                        XMLPORT.Run(XMLPORT::"Customer Excel Import Export", false, false, Customer);
                    end;
                }
                action(ImportCustomerExcel)
                {
                    ApplicationArea = All;
                    Caption = 'Import Customers';
                    Image = Import;
                    ToolTip = 'Import customers from an Excel-friendly CSV file.';

                    trigger OnAction()
                    var
                        Customer: Record Customer;
                    begin
                        XMLPORT.Run(XMLPORT::"Customer Excel Import Export", false, true, Customer);
                        CurrPage.Update(false);
                    end;
                }
            }
            group("Customer Status")
            {
                Caption = 'Customer Status';
                action(ReleaseCustomer)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Enabled = Rec."Approval Status" = Rec."Approval Status"::Open;
                    Image = ReleaseDoc;
                    ToolTip = 'Set the customer approval status to Released.';

                    // trigger OnAction()
                    // var
                    //     CustomerApprovalStatusMgt: Codeunit "Customer Approval Status Mgt.";
                    // begin
                    //     CustomerApprovalStatusMgt.ReleaseCustomer(Rec);
                    //     CurrPage.Update(false);
                    // end;
                }
                action(ReopenCustomer)
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    Enabled = Rec."Approval Status" = Rec."Approval Status"::Released;
                    Image = ReOpen;
                    ToolTip = 'Set the customer approval status back to Open.';

                    // trigger OnAction()
                    // var
                    //     CustomerApprovalStatusMgt: Codeunit "Customer Approval Status Mgt.";
                    // begin
                    //     CustomerApprovalStatusMgt.ReopenCustomer(Rec);
                    //     CurrPage.Update(false);
                    // end;
                }
                action(TryCatchErrorHandlingDemo)
                {
                    ApplicationArea = All;
                    Caption = 'Try Error Handling';
                    Image = CheckList;
                    ToolTip = 'Run the AL TryFunction error handling demo for the selected customer.';

                    trigger OnAction()
                    var
                        TryCatchErrorHandling: Codeunit "Try Catch Error Handling";
                    begin
                        TryCatchErrorHandling.ValidateCustomerEmail(Rec."No.");
                    end;
                }
            }
        }
    }
}
