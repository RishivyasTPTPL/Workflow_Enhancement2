// codeunit 90102 "Customer Approval Status Mgt."
// {
//     procedure ReleaseCustomer(var Customer: Record Customer)
//     var
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     begin
//         if ApprovalsMgmt.HasOpenApprovalEntries(Customer.RecordId) then
//             Error(CustomerHasOpenApprovalEntriesErr);

//         SetCustomerApprovalStatus(Customer, Customer."Approval Status"::Released);
//     end;

//     procedure ReopenCustomer(var Customer: Record Customer)
//     var
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     begin
//         if ApprovalsMgmt.HasOpenApprovalEntries(Customer.RecordId) then
//             Error(CustomerHasOpenApprovalEntriesErr);

//         SetCustomerApprovalStatus(Customer, Customer."Approval Status"::Open);
//     end;

//     procedure SetCustomerApprovalStatus(var Customer: Record Customer; NewStatus: Enum "Customer Approval Status")
//     begin
//         if Customer."Approval Status" = NewStatus then
//             exit;

//         Customer.Validate("Approval Status", NewStatus);
//         Customer.Modify(true);
//     end;

//     //RV Start
//     procedure SetCustomerApprovalStatusWithoutModify(var Customer: Record Customer; NewStatus: Enum "Customer Approval Status")
//     begin
//         if Customer."Approval Status" = NewStatus then
//             exit;

//         Customer.Validate("Approval Status", NewStatus);
//     end;

//     procedure ReleaseVendor(var Vendor: Record Vendor)
//     var
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     begin
//         if ApprovalsMgmt.HasOpenApprovalEntries(Vendor.RecordId) then
//             Error(VendorHasOpenApprovalEntriesErr);

//         SetVendorApprovalStatus(Vendor, Vendor."Approval Status"::Released);
//     end;

//     procedure ReopenVendor(var Vendor: Record Vendor)
//     var
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     begin
//         if ApprovalsMgmt.HasOpenApprovalEntries(Vendor.RecordId) then
//             Error(VendorHasOpenApprovalEntriesErr);

//         SetVendorApprovalStatus(Vendor, Vendor."Approval Status"::Open);
//     end;

//     procedure SetVendorApprovalStatus(var Vendor: Record Vendor; NewStatus: Enum "Customer Approval Status")
//     begin
//         if Vendor."Approval Status" = NewStatus then
//             exit;

//         Vendor.Validate("Approval Status", NewStatus);
//         Vendor.Modify(true);
//     end;

//     procedure SetVendorApprovalStatusWithoutModify(var Vendor: Record Vendor; NewStatus: Enum "Customer Approval Status")
//     begin
//         if Vendor."Approval Status" = NewStatus then
//             exit;

//         Vendor.Validate("Approval Status", NewStatus);
//     end;
//     //RV End

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSendCustomerForApproval', '', false, false)]
//     local procedure OnSendCustomerForApproval(var Customer: Record Customer)
//     begin
//         //RV Start
//         SetCustomerApprovalStatusWithoutModify(Customer, Customer."Approval Status"::"Pending Approval");
//         //RV End
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCancelCustomerApprovalRequest', '', false, false)]
//     local procedure OnCancelCustomerApprovalRequest(var Customer: Record Customer)
//     begin
//         //RV Start
//         SetCustomerApprovalStatusWithoutModify(Customer, Customer."Approval Status"::Open);
//         //RV End
//     end;

//     //RV Start
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSendVendorForApproval', '', false, false)]
//     local procedure OnSendVendorForApproval(var Vendor: Record Vendor)
//     begin
//         SetVendorApprovalStatusWithoutModify(Vendor, Vendor."Approval Status"::"Pending Approval");
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCancelVendorApprovalRequest', '', false, false)]
//     local procedure OnCancelVendorApprovalRequest(var Vendor: Record Vendor)
//     begin
//         SetVendorApprovalStatusWithoutModify(Vendor, Vendor."Approval Status"::Open);
//     end;
//     //RV End

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
//     local procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
//     var
//         Customer: Record Customer;
//         Vendor: Record Vendor;
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     begin
//         if TryGetCustomer(ApprovalEntry."Record ID to Approve", Customer) then begin
//             //RV Start
//             Customer.LockTable();
//             Customer.Get(Customer."No.");
//             //RV End

//             //RV Start
//             if HasOtherOpenApprovalEntries(Customer.RecordId, ApprovalEntry."Entry No.") then
//                 //RV End
//                 SetCustomerApprovalStatus(Customer, Customer."Approval Status"::"Pending Approval")
//             else
//                 SetCustomerApprovalStatus(Customer, Customer."Approval Status"::Released);

//             exit;
//         end;

//         //RV Start
//         if not TryGetVendor(ApprovalEntry."Record ID to Approve", Vendor) then
//             exit;

//         Vendor.LockTable();
//         Vendor.Get(Vendor."No.");

//         //RV Start
//         if HasOtherOpenApprovalEntries(Vendor.RecordId, ApprovalEntry."Entry No.") then
//             //RV End
//             SetVendorApprovalStatus(Vendor, Vendor."Approval Status"::"Pending Approval")
//         else
//             SetVendorApprovalStatus(Vendor, Vendor."Approval Status"::Released);
//         //RV End
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnRejectApprovalRequest', '', false, false)]
//     local procedure OnRejectApprovalRequest(var ApprovalEntry: Record "Approval Entry")
//     var
//         Customer: Record Customer;
//         Vendor: Record Vendor;
//     begin
//         if TryGetCustomer(ApprovalEntry."Record ID to Approve", Customer) then begin
//             //RV Start
//             Customer.LockTable();
//             Customer.Get(Customer."No.");
//             //RV End
//             SetCustomerApprovalStatus(Customer, Customer."Approval Status"::Open);
//             exit;
//         end;

//         //RV Start
//         if not TryGetVendor(ApprovalEntry."Record ID to Approve", Vendor) then
//             exit;

//         Vendor.LockTable();
//         Vendor.Get(Vendor."No.");
//         SetVendorApprovalStatus(Vendor, Vendor."Approval Status"::Open);
//         //RV End
//     end;

//     [TryFunction]
//     local procedure LoadCustomer(RecordIdToApprove: RecordId; var Customer: Record Customer)
//     var
//         RecRef: RecordRef;
//     begin
//         RecRef.Get(RecordIdToApprove);
//         RecRef.SetTable(Customer);
//     end;

//     local procedure TryGetCustomer(RecordIdToApprove: RecordId; var Customer: Record Customer): Boolean
//     begin
//         if RecordIdToApprove.TableNo <> Database::Customer then
//             exit(false);

//         exit(LoadCustomer(RecordIdToApprove, Customer));
//     end;

//     [TryFunction]
//     local procedure LoadVendor(RecordIdToApprove: RecordId; var Vendor: Record Vendor)
//     var
//         RecRef: RecordRef;
//     begin
//         RecRef.Get(RecordIdToApprove);
//         RecRef.SetTable(Vendor);
//     end;

//     local procedure TryGetVendor(RecordIdToApprove: RecordId; var Vendor: Record Vendor): Boolean
//     begin
//         if RecordIdToApprove.TableNo <> Database::Vendor then
//             exit(false);

//         exit(LoadVendor(RecordIdToApprove, Vendor));
//     end;

//     //RV Start
//     local procedure HasOtherOpenApprovalEntries(RecordIdToApprove: RecordId; CurrentApprovalEntryNo: Integer): Boolean
//     var
//         ApprovalEntry: Record "Approval Entry";
//     begin
//         ApprovalEntry.SetRange("Record ID to Approve", RecordIdToApprove);
//         ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
//         ApprovalEntry.SetFilter("Entry No.", '<>%1', CurrentApprovalEntryNo);
//         exit(not ApprovalEntry.IsEmpty());
//     end;
//     //RV End

//     local procedure CheckCustomerReleased(CustomerNo: Code[20])
//     var
//         Customer: Record Customer;
//     begin
//         if CustomerNo = '' then
//             exit;

//         if not Customer.Get(CustomerNo) then
//             exit;

//         if Customer."Approval Status" <> Customer."Approval Status"::Released then
//             Error(CustomerMustBeReleasedErr, Customer."No.", Customer.Name, Format(Customer."Approval Status"));
//     end;

//     //RV Start
//     local procedure CheckVendorReleased(VendorNo: Code[20])
//     var
//         Vendor: Record Vendor;
//     begin
//         if VendorNo = '' then
//             exit;

//         if not Vendor.Get(VendorNo) then
//             exit;

//         if Vendor."Approval Status" <> Vendor."Approval Status"::Released then
//             Error(VendorMustBeReleasedErr, Vendor."No.", Vendor.Name, Format(Vendor."Approval Status"));
//     end;
//     //RV End

//     [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', "Sell-to Customer No.", false, false)]
//     local procedure SalesHeader_OnAfterValidateSellToCustomerNo(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
//     begin
//         if not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice, Rec."Document Type"::"Return Order", Rec."Document Type"::"Credit Memo"]) then
//             exit;

//         CheckCustomerReleased(Rec."Sell-to Customer No.");
//     end;

//     //RV Start
//     [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', "Buy-from Vendor No.", false, false)]
//     local procedure PurchaseHeader_OnAfterValidateBuyFromVendorNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
//     begin
//         if not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice, Rec."Document Type"::"Return Order", Rec."Document Type"::"Credit Memo"]) then
//             exit;

//         CheckVendorReleased(Rec."Buy-from Vendor No.");
//     end;
//     //RV End

//     [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterValidateEvent', "Account Type", false, false)]
//     local procedure GenJournalLine_OnAfterValidateAccountType(var Rec: Record "Gen. Journal Line"; var xRec: Record "Gen. Journal Line"; CurrFieldNo: Integer)
//     begin
//         if Rec."Account Type" = Rec."Account Type"::Customer then
//             CheckCustomerReleased(Rec."Account No.");

//         //RV Start
//         if Rec."Account Type" = Rec."Account Type"::Vendor then
//             CheckVendorReleased(Rec."Account No.");
//         //RV End
//     end;

//     //RV Start
//     [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterValidateEvent', "Account No.", false, false)]
//     local procedure GenJournalLine_OnAfterValidateAccountNo(var Rec: Record "Gen. Journal Line"; var xRec: Record "Gen. Journal Line"; CurrFieldNo: Integer)
//     begin
//         if Rec."Account Type" = Rec."Account Type"::Customer then
//             CheckCustomerReleased(Rec."Account No.");

//         if Rec."Account Type" = Rec."Account Type"::Vendor then
//             CheckVendorReleased(Rec."Account No.");
//     end;

//     [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterValidateEvent', "Bal. Account Type", false, false)]
//     local procedure GenJournalLine_OnAfterValidateBalAccountType(var Rec: Record "Gen. Journal Line"; var xRec: Record "Gen. Journal Line"; CurrFieldNo: Integer)
//     begin
//         if Rec."Bal. Account Type" = Rec."Bal. Account Type"::Customer then
//             CheckCustomerReleased(Rec."Bal. Account No.");

//         if Rec."Bal. Account Type" = Rec."Bal. Account Type"::Vendor then
//             CheckVendorReleased(Rec."Bal. Account No.");
//     end;

//     [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterValidateEvent', "Bal. Account No.", false, false)]
//     local procedure GenJournalLine_OnAfterValidateBalAccountNo(var Rec: Record "Gen. Journal Line"; var xRec: Record "Gen. Journal Line"; CurrFieldNo: Integer)
//     begin
//         if Rec."Bal. Account Type" = Rec."Bal. Account Type"::Customer then
//             CheckCustomerReleased(Rec."Bal. Account No.");

//         if Rec."Bal. Account Type" = Rec."Bal. Account Type"::Vendor then
//             CheckVendorReleased(Rec."Bal. Account No.");
//     end;
//     //RV End
//      [EventSubscriber(ObjectType::Page, page::"Customer Card", 'OnBeforeActionEvent', 'SendApprovalRequest', false, false)]
//     local procedure OnBeforeActionEventSendApprovalRequestCustomer(var Rec: Record Customer)
//     begin
 
 
//         Rec.TestField("Salesperson Code");
//         if Rec."GST Customer Type" <> Rec."GST Customer Type"::Export then
//             Rec.TestField("State Code");
//         Rec.TestField(Address);
//         Rec.TestField("Address 2");
//         Rec.TestField("Country/Region Code");
//         Rec.TestField(City);
//         Rec.TestField("Post Code");
//         Rec.TestField("Gen. Bus. Posting Group");
//         Rec.TestField("Customer Posting Group");
//         if Rec."GST Customer Type" = Rec."GST Customer Type"::Export then
//             Rec.TestField("Currency Code");
//         Rec.TestField("Payment Terms Code");
//         Rec.TestField("GST Customer Type");
 
//         Rec.TestField("Mobile Phone No.");
//         Rec.TestField("E-Mail");
//         Rec.TestField(Contact);
 
//         if Rec."GST Customer Type" <> Rec."GST Customer Type"::Export then
//             if Rec."P.A.N. Status" = Rec."P.A.N. Status"::" " then begin
//                 Rec.TestField("Assessee Code");
//                 Rec.TestField("P.A.N. No.");
//             end;
 
//         if Rec."GST Customer Type" = Rec."GST Customer Type"::Registered then
//             Rec.TestField("GST Registration No.");
//         Rec.TestField("Approval Status", Rec."Approval Status"::Open);
//     end;
 
//     [EventSubscriber(ObjectType::Page, page::"Vendor Card", 'OnBeforeActionEvent', 'SendApprovalRequest', false, false)]
//     local procedure OnBeforeActionEventSendApprovalRequestVendor(var Rec: Record Vendor)
//     var
//     begin
//         if Rec."GST Vendor Type" <> Rec."GST Vendor Type"::Import then
//             Rec.TestField("State Code");
//         Rec.TestField(Address);
//         Rec.TestField("Address 2");
//         Rec.TestField("Country/Region Code");
//         Rec.TestField(City);
//         Rec.TestField("Post Code");
//         Rec.TestField("Gen. Bus. Posting Group");
//         Rec.TestField("Vendor Posting Group");
//         Rec.TestField("Mobile Phone No.");
//         Rec.TestField("E-Mail");
//         Rec.TestField(Contact);
//         if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then
//             Rec.TestField("Currency Code");
 
//         if Rec."GST Vendor Type" <> Rec."GST Vendor Type"::Import then
//             if Rec."P.A.N. Status" = Rec."P.A.N. Status"::" " then begin
//                 Rec.TestField("Assessee Code");
//                 Rec.TestField("P.A.N. No.");
//             end;
//         Rec.TestField("GST Vendor Type");
 
//         if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Registered then
//             Rec.TestField("GST Registration No.");
//         Rec.TestField("Approval Status", Rec."Approval Status"::Open);
 
//     end;
 
//     [EventSubscriber(ObjectType::Page, page::"Contact Card", 'OnBeforeActionEvent', 'SendApprovalRequest', false, false)]
//     local procedure OnBeforeActionEventSendApprovalRequestContact(var Rec: Record Contact)
//     var
//     begin
//         Rec.TestField("Mobile Phone No.");
//         Rec.TestField("E-Mail");
//         Rec.TestField("Contact Person 1");
//         Rec.TestField("Approval Status", Rec."Approval Status"::Open);
 
//     end;

//     var
//         CustomerHasOpenApprovalEntriesErr: Label 'You cannot change the status while the customer has open approval entries.';
//         VendorHasOpenApprovalEntriesErr: Label 'You cannot change the status while the vendor has open approval entries.';
//         CustomerMustBeReleasedErr: Label 'Customer %1 %2 must be in Released status. Current approval status is %3.';
//         VendorMustBeReleasedErr: Label 'Vendor %1 %2 must be in Released status. Current approval status is %3.';

// }
