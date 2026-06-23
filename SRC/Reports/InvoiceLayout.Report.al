report 90102 "Invoice - Layout"
{
    ApplicationArea = All;
    Caption = 'Invoice - Layout';
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = NestedReport;
    // RDLCLayout = './src/Layout/InvoicePraticalmethod.rdl';
    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {

            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
            RequestFilterFields = "No.";

            column(No_SalesHeader; "No.") { }
            column(OutPut; OutPut) { }
            column(CopyMsg; CopyMsg) { }

            // EXPORTER
            column(Name_CompanyInfo; CompanyInfoRec.Name) { }
            column(Address_CompanyInfo; CompanyInfoRec.Address) { }
            column(Address2_CompanyInfo; CompanyInfoRec."Address 2") { }
            column(City_CompanyInfo; CompanyInfoRec.City) { }
            column(PostCode_CompanyInfo; CompanyInfoRec."Post Code") { }
            column(County_CompanyInfo; CompanyInfoRec.County) { }
            column(CountryRegionCode_CompanyInfo; CompanyInfoCountryRegionText) { }
            column(PhoneNo_CompanyInfo; CompanyInfoRec."Phone No.") { }
            column(Email_CompanyInfo; CompanyInfoRec."E-Mail") { }

            // CONSIGNEE
            column(ShiptoName_SalesHeader; "Ship-to Name") { }
            column(ShiptoContact_SalesHeader; "Ship-to Contact") { }
            column(ShiptoAddress_SalesHeader; "Ship-to Address") { }
            column(ShiptoAddress2_SalesHeader; "Ship-to Address 2") { }
            column(ShiptoCity_SalesHeader; "Ship-to City") { }
            column(ShiptoCounty_SalesHeader; "Ship-to County") { }
            column(ShiptoPostCode_SalesHeader; "Ship-to Post Code") { }
            column(ShiptoPhoneNo_SalesHeader; "Ship-to Phone No.") { }
            column(ShiptoCountryName_SalesHeader; ShiptoCountryRegionCodeText) { }

            // BUYER
            column(SelltoContact_SalesHeader; "Sell-to Contact") { }
            column(SelltoCustomerName_SalesHeader; "Sell-to Customer Name") { }
            column(SelltoAddress_SalesHeader; "Sell-to Address") { }
            column(SelltoAddress2_SalesHeader; "Sell-to Address 2") { }
            column(SelltoCity_SalesHeader; "Sell-to City") { }
            column(SelltoCounty_SalesHeader; "Sell-to County") { }
            column(SelltoCountryName_SalesHeader; SelltoCountryRegionCodeText) { }
            column(SelltoPostCode_SalesHeader; "Sell-to Post Code") { }
            column(SelltoPhoneNo_SalesHeader; "Sell-to Phone No.") { }

            // NOTIFY
            column(BilltoName_SalesHeader; "Bill-to Name") { }
            column(BilltoCity_SalesHeader; "Bill-to City") { }
            column(BilltoCounty_SalesHeader; "Bill-to County") { }
            column(BilltoAddress_SalesHeader; "Bill-to Address") { }
            column(BilltoContact_SalesHeader; "Bill-to Contact") { }
            column(BilltoAddress2_SalesHeader; "Bill-to Address 2") { }
            column(BilltoPostCode_SalesHeader; "Bill-to Post Code") { }
            column(BilltoContactNo_SalesHeader; "Bill-to Contact No.") { }
            column(BilltoCountryName_SalesHeader; BilltoCountryRegionCodeText) { }

            // LAST PART
            column(PaymentMethodCode_SalesHeader; "Payment Method Code") { }
            column(PaymentTermsCode_SalesHeader; "Payment Terms Code") { }
            column(ShipmentMethodCode_SalesHeader; "Shipment Method Code") { }
            column(PaymentTermsDescription_PaymentTerm; paymentTermsRec.Description) { }
            column(ShipmentMethodDescription_ShipmentMethod; shipmentMethodRec.Description) { }
            column(CurrencyCode_SalesHeader; "Currency Code") { }
            column(CurrencyDescription_Currency; CurrencyRec.Description) { }

            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = sorting(Number);
                dataitem(PageLoop; Integer)
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));

                    dataitem("Sales Line"; "Sales Line")
                    {
                        DataItemLinkReference = SalesHeader;
                        DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                        DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                        column(LineNo_SalesLine; "Line No.") { }
                        column(DocumentNo_SalesLine; "Document No.") { }
                        column(No_SalesLine; "No.") { }
                        column(Description_SalesLine; Description) { }
                        column(Quantity_SalesLine; Quantity) { }
                        column(UnitofMeasure_SalesLine; "Unit of Measure") { }
                        column(UnitPrice_SalesLine; "Unit Price") { }
                        column(LineDiscountAmount_SalesLine; "Line Discount Amount") { }
                        column(InvDiscountAmount_SalesLine; "Inv. Discount Amount") { }
                        column(TotalAmount_SalesLine; TotalAmount) { }
                        column(Type_SalesLine; "Type") { }


                        trigger OnAfterGetRecord()
                        begin
                            TotalAmount := "Quantity" * "Unit Price";
                        end;
                    }
                    dataitem(BlankLine; Integer)
                    {
                        DataItemTableView = sorting(Number);

                        column(BlankLine_Number; Number) { }

                        trigger OnPreDataItem()
                        var
                            LoopCount: Integer;
                            MaxLinePerPage: Integer;

                        begin
                            MaxLinePerPage := 34;

                            if salesLineCount = MaxLinePerPage then
                                CurrReport.Break();
                            if salesLineCount > MaxLinePerPage then begin
                                LoopCount := salesLineCount mod MaxLinePerPage;
                                BlankLine.SetRange(Number, 1, MaxLinePerPage - LoopCount);
                            end else
                                BlankLine.SetRange(Number, 1, MaxLinePerPage - salesLineCount);

                            // LoopCount := salesLineCount mod MaxLinePerPage;
                            // if LoopCount = 0 then
                            //     BlankLine.SetRange(Number, 1, 0)
                            // else
                            //     BlankLine.SetRange(Number, 1, MaxLinePerPage - LoopCount);
                        end;
                    }
                }

                trigger OnPreDataItem()
                begin
                    OutPut := NoOfCopies + 1;
                    CopyLoop.SetRange(Number, 1, OutPut);
                    OutPut := 1;
                end;

                trigger OnAfterGetRecord()
                begin
                    if Number = 1 then
                        CopyMsg := 'Original copy';

                    if Number = 2 then
                        CopyMsg := 'Duplicate copy';

                    if Number > 2 then
                        CopyMsg := 'Extra Copy';


                    if Number > 1 then
                        OutPut := OutPut + 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if not shipmentMethodRec.Get(SalesHeader."Shipment Method Code") then;
                if not paymentTermsRec.Get(SalesHeader."Payment Terms Code") then;
                if CountriesRegionsRec.Get(SalesHeader."Bill-to Country/Region Code") then
                    BilltoCountryRegionCodeText := CountriesRegionsRec.Name;

                if CountriesRegionsRec.Get(SalesHeader."Sell-to Country/Region Code") then
                    SelltoCountryRegionCodeText := CountriesRegionsRec.Name;
                if CountriesRegionsRec.Get(SalesHeader."Ship-to Country/Region Code") then
                    ShiptoCountryRegionCodeText := CountriesRegionsRec.Name;
                if not CurrencyRec.Get(SalesHeader."Currency Code") then;

                salesLineRec.Reset();
                salesLineRec.SetRange("Document No.", SalesHeader."No.");
                salesLineRec.SetRange("Document Type", SalesHeader."Document Type");
                if salesLineRec.FindSet() then
                    salesLineCount := salesLineRec.Count()
                else
                    salesLineCount := 0;
            end;
        }
    }
    requestpage
    {
        layout
        {

            area(Content)
            {
                field(NoOfCopiess; NoOfCopies)
                {
                    Caption = 'No of Copies';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the number of copies to print for this document.';
                }
            }
        }
    }
    rendering
    {
        layout(NestedReportList)
        {
            Type = RDLC;
            Caption = 'Invoice Pactical';
            Summary = 'Invoice Pactical';
            LayoutFile = './src/Layout/InvoicePraticalmethod.rdl';

        }
        layout(NestedReport)
        {
           Type = RDLC;
            Caption = 'Invoice Default';
            Summary = 'List of item show';
            LayoutFile = './src/Layout/Inviocevoice.rdl';
        }
    }
    labels
    {
        Invoice_lbl = 'Invoice';
        InvoiceDate_lbl = 'Invoice Date';
        Consignee_lbl = 'CONSIGNEE';
        Buyer_lbl = 'BUYER';
        Notify_lbl = 'NOTIFY';
        Exporter_lbl = 'EXPORTER';
        PaymentMethod_lbl = 'Payment Method';
        PaymentTerms_lbl = 'Payment Terms';
        ShipmentMethod_lbl = 'Shipment Method';
        Currency_lbl = 'Currency';
        Sr_lbl = 'Sr.';
        ItemNo_lbl = 'Item No.';
        Description_lbl = 'Description';
        Quantity_lbl = 'Quantity';
        UnitofMeasure_lbl = 'Unit of Measure';
        Rate_lbl = 'Rate';
        Amount_lbl = 'Amount';
        AmountinWords_lbl = 'Amount in Words';
        TotalAmount_lbl = 'Total Amount';
        TotalLineDiscount_lbl = 'Total Line Discount';
        TotalInvoiceDiscount_lbl = 'Total Invoice Discount';
        TotalPayable_lbl = 'Total Payable';
        Page_lbl = 'Page';
        Of_lbl = 'of';
    }


    trigger OnPreReport()
    begin
        CompanyInfoRec.Get();
        CompanyInfoRec.CalcFields(Picture);
        if CountriesRegionsRec.Get(CompanyInfoRec."Country/Region Code") then
            CompanyInfoCountryRegionText := CountriesRegionsRec.Name;
    end;

    var
        CompanyInfoRec: Record "Company Information";
        CountriesRegionsRec: Record "Country/Region";
        shipmentMethodRec: Record "Shipment Method";
        paymentTermsRec: Record "Payment Terms";
        salesLineRec: Record "Sales Line";
        CurrencyRec: Record Currency;
        salesLineCount: Integer;
        CompanyInfoCountryRegionText: Text[50];
        SelltoCountryRegionCodeText: Text[50];
        BilltoCountryRegionCodeText: Text[50];
        ShiptoCountryRegionCodeText: Text[50];
        NoOfCopies: Integer;
        OutPut: Integer;
        CopyMsg: Text;
        TotalAmount: Decimal;
}
