codeunit 90107 "Try Catch Error Handling"
{

    procedure RunCustomerDemo(CustomerNo: Code[20])
    var
        Customer: Record Customer;
    begin
        ClearLastError();

        if TryLoadCustomer(CustomerNo, Customer) then
            Message(CustomerLoadedMsg, Customer."No.", Customer.Name)
        else
            Message(CaughtErrorMsg, GetLastErrorText());
    end;

    procedure ValidateCustomerEmail(CustomerNo: Code[20]): Boolean
    var
        Customer: Record Customer;
    begin
        ClearLastError();

        if TryValidateCustomerEmail(CustomerNo, Customer) then begin
            Message(CustomerEmailValidMsg, Customer."No.", Customer."E-Mail");
            exit(true);
        end;

        Message(CaughtErrorMsg, GetLastErrorText());
        exit(false);
    end;

    [TryFunction]
    local procedure TryLoadCustomer(CustomerNo: Code[20]; var Customer: Record Customer)
    begin
        if CustomerNo = '' then
            Error(CustomerNoRequiredErr);

        Customer.Get(CustomerNo);
    end;

    [TryFunction]
    local procedure TryValidateCustomerEmail(CustomerNo: Code[20]; var Customer: Record Customer)
    begin
        if CustomerNo = '' then
            Error(CustomerNoRequiredErr);

        Customer.Get(CustomerNo);

        if Customer."E-Mail" = '' then
            Error(CustomerEmailRequiredErr, Customer."No.");
    end;

    var
        CaughtErrorMsg: Label 'Error caught and handled:\%1';
        CustomerLoadedMsg: Label 'Customer %1 - %2 loaded successfully.';
        CustomerEmailValidMsg: Label 'Customer %1 has a valid email: %2';
        CustomerNoRequiredErr: Label 'Customer No. is required.';
        CustomerEmailRequiredErr: Label 'Customer %1 does not have an email address.';
}
