report 90105 "QR Report"
{
    ApplicationArea = All;
    Caption = 'QR Report';
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'QR Report.rdl';
    dataset
    {
        dataitem(TransferLine; "Transfer Line")
        {
            RequestFilterFields = "Document No.", "Item No.", "Line No.";
            column(DocumentNo_TransferLine; "Document No.")
            {
            }

            column(ItemNo_TransferLine; "Item No.")
            {
            }
            column(LineNo_TransferLine; "Line No.")
            {
            }

            column(QR_Code; "QR Code")
            {
            }

            trigger OnAfterGetRecord()
            var
                SwissQRCodeCU: Codeunit "Swiss QR Code Helper";
                QRTempBlob: Codeunit "Temp Blob";
                SourceText: Text;
                FileName: Text;
                InStreamVar: InStream;
                OutStreamVar: OutStream;
            begin
                SourceText := CreateQRPayload(TransferLine);

                SwissQRCodeCU.GenerateQRCodeImage(SourceText, QRTempBlob);

                if QRTempBlob.HasValue() then begin
                    FileName := "Document No." + '_' + format("Line No.") + '_QR.PNG';
                    QRTempBlob.CreateInStream(InStreamVar);

                    TransferLine."QR Code".CreateOutStream(OutStreamVar);
                    CopyStream(OutStreamVar, InStreamVar);
                    // TransferLine.Modify(true);
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    local procedure CreateQRPayload(TransferLine: Record "Transfer Line"): Text
    var
        TransferHeader: Record "Transfer Header";
    begin
        TransferHeader.Get(TransferLine."Document No.");

        exit(
            '{' +
            '"DocumentNo":"' + TransferHeader."No." + '",' +
            '"LineNo":' + Format(TransferLine."Line No.") + ',' +
            '"ItemNo":"' + TransferLine."Item No." + '",' +
            '"TransferFrom":"' + TransferHeader."Transfer-from Code" + '",' +
            '"TransferTo":"' + TransferHeader."Transfer-to Code" + '",' +
            '"Qty":"' + Format(TransferLine."Quantity") + '",' +
            // '"ResourceNo":"' + TransferHeader."Assigned Resource No." + '"' +
            '}'
        );
    end;
}
