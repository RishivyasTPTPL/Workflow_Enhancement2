xmlport 90105 "Customer Excel Import Export"
{
    Caption = 'Customer Excel Import Export';
    Direction = Both;
    Format = VariableText;
    FieldSeparator = ',';
    FieldDelimiter = '"';
    TextEncoding = UTF8;
    FormatEvaluate = Xml;
    UseRequestPage = false;
    DefaultFieldsValidation = true;

    schema
    {
        textelement(Customers)
        {
            tableelement(Customer; Customer)
            {
                AutoSave = true;
                AutoUpdate = true;
                AutoReplace = false;

                fieldelement(No; Customer."No.")
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                fieldelement(Name; Customer.Name)
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                fieldelement(Address; Customer.Address)
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                fieldelement(City; Customer.City)
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                fieldelement(PostCode; Customer."Post Code")
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                fieldelement(PhoneNo; Customer."Phone No.")
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                fieldelement(Email; Customer."E-Mail")
                {
                    trigger OnBeforePassField()
                    begin
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignField()
                    begin
                        ImportedFieldCount += 1;
                    end;
                }
                textelement(ApprovalStatus)
                {
                    trigger OnBeforePassVariable()
                    begin
                        ApprovalStatus := Format(Customer."Approval Status");
                        ExportedFieldCount += 1;
                    end;

                    trigger OnAfterAssignVariable()
                    begin
                        if ApprovalStatus <> '' then
                            Evaluate(Customer."Approval Status", ApprovalStatus);

                        ImportedFieldCount += 1;
                    end;
                }

                trigger OnPreXmlItem()
                begin
                    ExportedRecordCount := 0;
                end;

                trigger OnAfterGetRecord()
                begin
                    ExportedRecordCount += 1;
                end;

                trigger OnAfterInitRecord()
                begin
                    ImportedRecordCount += 1;
                end;

                trigger OnBeforeInsertRecord()
                begin
                    InsertedRecordCount += 1;
                end;

                trigger OnAfterInsertRecord()
                begin
                end;

                trigger OnBeforeModifyRecord()
                begin
                    ModifiedRecordCount += 1;
                end;

                trigger OnAfterModifyRecord()
                begin
                end;
            }
        }
    }

    trigger OnInitXmlPort()
    begin
        ClearCounters();
    end;

    trigger OnPreXmlPort()
    begin
        ClearCounters();
    end;

    trigger OnPostXmlPort()
    begin
        if CurrXMLport.ImportFile then
            Message(
                'Customer import completed.\Records read: %1\Inserted: %2\Modified: %3\Fields read: %4',
                ImportedRecordCount, InsertedRecordCount, ModifiedRecordCount, ImportedFieldCount)
        else
            Message(
                'Customer export completed.\Records exported: %1\Fields exported: %2',
                ExportedRecordCount, ExportedFieldCount);
    end;

    local procedure ClearCounters()
    begin
        ExportedRecordCount := 0;
        ExportedFieldCount := 0;
        ImportedRecordCount := 0;
        ImportedFieldCount := 0;
        InsertedRecordCount := 0;
        ModifiedRecordCount := 0;
    end;

    var
        ExportedRecordCount: Integer;
        ExportedFieldCount: Integer;
        ImportedRecordCount: Integer;
        ImportedFieldCount: Integer;
        InsertedRecordCount: Integer;
        ModifiedRecordCount: Integer;
}
