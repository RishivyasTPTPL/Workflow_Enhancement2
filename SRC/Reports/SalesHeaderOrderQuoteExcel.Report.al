report 90101 "Sales Header Order Quote Excel"
{
    ApplicationArea = All;
    Caption = 'Sales Header Order Quote Excel';
    ProcessingOnly = true;
    UsageCategory = ReportsAndAnalysis;
    UseRequestPage = false;

    trigger OnPreReport()
    begin
        ExportSalesHeadersToExcel();
    end;

    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        TempSheetExcelBuffer: Record "Excel Buffer" temporary;
        SalesHeader: Record "Sales Header";
        OrderSheetNameLbl: Label 'Order';
        QuoteSheetNameLbl: Label 'Quote';
        ReportCaptionLbl: Label 'Sales Header Export';
        ExcelFileNameLbl: Label 'SalesHeader_Order_Quote';
        NoCaptionLbl: Label 'No';
        DocumentTypeCaptionLbl: Label 'Document type';

    local procedure ExportSalesHeadersToExcel()
    begin
        TempExcelBuffer.CreateNewBook(GetSheetName(SalesHeader."Document Type"::Order));
        FillSheet(SalesHeader."Document Type"::Order);
        TempExcelBuffer.WriteAllToCurrentSheet(TempSheetExcelBuffer);

        TempExcelBuffer.SelectOrAddSheet(GetSheetName(SalesHeader."Document Type"::Quote));
        FillSheet(SalesHeader."Document Type"::Quote);
        TempExcelBuffer.WriteAllToCurrentSheet(TempSheetExcelBuffer);

        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename(ExcelFileNameLbl);
        TempExcelBuffer.OpenExcel();
    end;

    local procedure FillSheet(DocumentType: Enum "Sales Document Type")
    begin
        TempSheetExcelBuffer.Reset();
        TempSheetExcelBuffer.DeleteAll();
        TempSheetExcelBuffer.ClearNewRow();

        AddHeaderRow();

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", DocumentType);

        if SalesHeader.FindSet() then
            repeat
                TempSheetExcelBuffer.NewRow();
                TempSheetExcelBuffer.AddColumn(SalesHeader."No.", false, '', false, false, false, '', TempSheetExcelBuffer."Cell Type"::Text);
                TempSheetExcelBuffer.AddColumn(Format(SalesHeader."Document Type"), false, '', false, false, false, '', TempSheetExcelBuffer."Cell Type"::Text);
            until SalesHeader.Next() = 0;
    end;

    local procedure AddHeaderRow()
    begin
        TempSheetExcelBuffer.NewRow();
        TempSheetExcelBuffer.AddColumn(NoCaptionLbl, false, '', true, false, false, '', TempSheetExcelBuffer."Cell Type"::Text);
        TempSheetExcelBuffer.AddColumn(DocumentTypeCaptionLbl, false, '', true, false, false, '', TempSheetExcelBuffer."Cell Type"::Text);
    end;

    local procedure GetSheetName(DocumentType: Enum "Sales Document Type"): Text[250]
    begin
        case DocumentType of
            SalesHeader."Document Type"::Order:
                exit(OrderSheetNameLbl);
            SalesHeader."Document Type"::Quote:
                exit(QuoteSheetNameLbl);
        end;

        exit(ReportCaptionLbl);
    end;
}
