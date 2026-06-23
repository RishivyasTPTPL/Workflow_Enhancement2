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
//         Customer.Modify(false);
//     end;

//     //RV Start
//     procedure SetCustomerApprovalStatusWithoutModify(var Customer: Record Customer; NewStatus: Enum "Customer Approval Status")
//     begin
//         if Customer."Approval Status" = NewStatus then
//             exit;

//         Customer.Validate("Approval Status", NewStatus);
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

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
//     local procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
//     var
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//         Customer: Record Customer;
//     begin
//         if not TryGetCustomer(ApprovalEntry."Record ID to Approve", Customer) then
//             exit;

//         if ApprovalsMgmt.HasOpenApprovalEntries(Customer.RecordId) then
//             SetCustomerApprovalStatus(Customer, Customer."Approval Status"::"Pending Approval")
//         else
//             SetCustomerApprovalStatus(Customer, Customer."Approval Status"::Released);
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnRejectApprovalRequest', '', false, false)]
//     local procedure OnRejectApprovalRequest(var ApprovalEntry: Record "Approval Entry")
//     var
//         Customer: Record Customer;
//     begin
//         if not TryGetCustomer(ApprovalEntry."Record ID to Approve", Customer) then
//             exit;

//         SetCustomerApprovalStatus(Customer, Customer."Approval Status"::Open);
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

//     var
//         CustomerHasOpenApprovalEntriesErr: Label 'You cannot change the status while the customer has open approval entries.';
// }
