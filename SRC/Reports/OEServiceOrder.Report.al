
// report 90102 "OE Service Order"
// {
//     ApplicationArea = All;
//     Caption = 'Work Order';
//     UsageCategory = ReportsAndAnalysis;
//     DefaultLayout = RDLC;
//     RDLCLayout = './Src/Layouts/ServiceOrder.rdl';
//     dataset
//     {
//         dataitem(PurchaseHeader; "Purchase Header")
//         {
//             DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(order), "OE Purchase Type" = filter(Service | Direct));
//             RequestFilterFields = "No.";
//             column(UnitPriceHeading; UnitPriceHeading)
//             {
//             }
//             column(BasicTotalHeading; BasicTotalHeading)
//             {
//             }
//             //DS::25032026 ++
//             column(AmendmentWorkOrderNo; AmendmentWorkNo)
//             {
//             }
//             column(AmendmentDate; AmendmentDate)
//             {
//             }
//             column(AmendmentReason; AmendmentReason)
//             {
//             }
//             column("OECreatedBy"; 010101)
//             {
//             }
//             //DS::25032026 --
//             //DS::31032026 ++
//             column(TransactionRef; IndentNosText)
//             {
//             }
//             column(TransactionRefDate; IndentDatesText)
//             {
//             }
//             column(MTONosText; MTONosText)
//             {
//             }
//             column(MTODatesText; MTODatesText)
//             {
//             }
//             column(OECommencementDate_PurchaseHeader; 01012028)
//             {
//             }
//             column(OECompletionDate_PurchaseHeader; 01012026)
//             {
//             }
//             column(OETakingOverDate_PurchaseHeader; 01012027)
//             {
//             }
//             column(ReportTitle_PurchaseHeader; ReportTitle)//DS::13042026
//             {
//             }
//             //DS::31032026 --
//             dataitem(CopyLoop; Integer)
//             {
//                 DataItemTableView = SORTING(Number);
//                 dataitem(PageLoop; Integer)
//                 {
//                     DataItemTableView = SORTING(Number)
//                                         WHERE(Number = CONST(1));
//                     column(OrderCopyText; STRSUBSTNO(Text004_Lbl, CopyText))
//                     {
//                     }
//                     column(OutputNo; OutputNo)
//                     {
//                     }
//                     column(LineWise; ItemLineWise) { }
//                     column(No_PurchaseHeader; PurchaseHeader."No.")
//                     {
//                     }
//                     column(PostingDate_PurchaseHeader; PurchaseHeader."Posting Date")
//                     {
//                     }
//                     column(ShortcutDimension2Code_PurchaseHeader; PurchaseHeader."Shortcut Dimension 2 Code")
//                     {
//                     }
//                     column(CompanyInfo_Picture; CompanyInfo.Picture)
//                     {
//                     }
//                     column(CompanyInfo_CINNo; CompanyInfo."OE CIN No.")
//                     {
//                     }
//                     column(CompanyInfo_HomePage; CompanyInfo."Home Page")
//                     {
//                     }
//                     column(CompanyInfo_Name; CompanyInfo.Name) { }
//                     column(ProjectName; ProjectName) { }//DS::31032026 ++
//                     column(OfficeLocationAddress; OfficeLocationAddress) { }
//                     column(OfficeLocationAddress2; OfficeLocationAddress2) { }
//                     column(OfficeLocationCity; OfficeLocationCity) { }
//                     column(OfficeLocationStateName; OfficeLocationStateName) { }
//                     column(OfficeLocationPhoneNo; OfficeLocationPhoneNo) { }
//                     column(OfficeLocationEmail; OfficeLocationEmail) { }
//                     column(BilltoLocationPosAddress; BilltoLocationPosAddress) { }
//                     column(BilltoLocationPosAddress2; BilltoLocationPosAddress2) { }
//                     column(BilltoLocationPosCity; BilltoLocationPosCity) { }
//                     column(BilltoLocationPosStateName; BilltoLocationPosStateName) { }
//                     column(BilltoLocationPosStateCode; 'IND') { }
//                     column(BilltoLocationPosGSTIN; '001849383Y727') { }
//                     column(BilltoLocationPosPANNO; 'CGIPV9500Q') { }
//                     column(BilltoLocationPosPhoneNo; BilltoLocationPosPhoneNo) { }
//                     column(BilltoLocationPosEmail; BilltoLocationPosEmail) { }
//                     column(BilltoLocationPosPostCode; BilltoLocationPosPostCode) { }
//                     column(BuyfromVendorName_PurchaseHeader; PurchaseHeader."Buy-from Vendor Name")
//                     {
//                     }
//                     column(BuyfromAddress_PurchaseHeader; PurchaseHeader."Buy-from Address")
//                     {
//                     }
//                     column(BuyfromAddress2_PurchaseHeader; PurchaseHeader."Buy-from Address 2")
//                     {
//                     }
//                     column(BuyfromCity_PurchaseHeader; PurchaseHeader."Buy-from City")
//                     {
//                     }
//                     column(BuyfromPostCode_PurchaseHeader; PurchaseHeader."Buy-from Post Code")
//                     {
//                     }
//                     column(BuyfromStateCode_PurchaseHeader; BuyfromVendor."State Code")
//                     {
//                     }
//                     column(BuyfromContact_PurchaseHeader; PurchaseHeader."Buy-from Contact")
//                     {
//                     }
//                     column(BuyfromState_Description; BuyfromState.Description) { }
//                     column(BuyfromVendor_MobilePhoneNo; BuyfromVendor."Mobile Phone No.") { }
//                     column(VendorGSTRegNo_PurchaseHeader; 09090)
//                     {
//                     }
//                     column(BuyfromVendor_PanNo; 'SFGHJHGF') { }
//                     column(BuyfromVendor_Email; BuyfromVendor."E-Mail") { }
//                     column(LocationCode_PurchaseHeader; PurchaseHeader."Location Code")
//                     {
//                     }
//                     column(ShiptoName_PurchaseHeader; PurchaseHeader."Ship-to Name")
//                     {
//                     }
//                     column(ShiptoAddress_PurchaseHeader; PurchaseHeader."Ship-to Address")
//                     {
//                     }
//                     column(ShiptoAddress2_PurchaseHeader; PurchaseHeader."Ship-to Address 2")
//                     {
//                     }
//                     column(ShiptoCity_PurchaseHeader; PurchaseHeader."Ship-to City")
//                     {
//                     }
//                     column(ShiptoPostCode_PurchaseHeader; PurchaseHeader."Ship-to Post Code")
//                     {
//                     }
//                     column(LocationStateCode_PurchaseHeader; PurchaseHeader."Location State Code")
//                     {
//                     }
//                     column(ShiptoLocationState_Name; ShiptoLocationState.Description)
//                     {
//                     }
//                     column(ShiptoContact_PurchaseHeader; PurchaseHeader."Ship-to Contact")
//                     {
//                     }
//                     column(ShiptoPhoneNo_PurchaseHeader; PurchaseHeader."Ship-to Phone No.")
//                     {
//                     }
//                     column(OERemarks_PurchaseHeader; 'TTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTT')
//                     {
//                     }
//                     column(OENotes_PurchaseHeader; 'TYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY')
//                     {
//                     }
//                     column(CurrencyCode_PurchaseHeader; PurchaseHeader."Currency Code")
//                     {
//                     }
//                     column(TotalLineAmount; TotalLineAmount) { }
//                     column(TotalAssessableValue; TotalAssessableValue) { }
//                     column(GSTComponentCode1; GSTComponentCodeName[6] + ' Amount')
//                     {
//                     }
//                     column(GSTComponentCode2; GSTComponentCodeName[2] + ' Amount')
//                     {
//                     }
//                     column(GSTComponentCode3; GSTComponentCodeName[3] + ' Amount')
//                     {
//                     }
//                     column(GSTCompAmount1; Abs(SGSTAmt))
//                     {
//                     }
//                     column(GSTCompAmount2; Abs(CGSTAmt))
//                     {
//                     }
//                     column(GSTCompAmount3; Abs(IGSTAmt))
//                     {
//                     }
//                     column(TotalOrderValue; TotalOrderValue) { }
//                     column(AmountInWordsCurrCode; AmountInWordsCurrCode)
//                     {
//                     }
//                     dataitem("Purchase Line"; "Purchase Line")
//                     {
//                         DataItemLinkReference = PurchaseHeader;
//                         DataItemLink = "Document Type" = field("Document Type"),
//                                        "Document No." = field("No.");
//                         DataItemTableView = sorting("Document Type", "Document No.", "Line No.") where(Type = filter(" " | Item | "G/L Account"));
//                         column(SrNo; SrNo)
//                         {
//                         }
//                         column(DocumentNo_PurchaseLine; "Document No.")
//                         {
//                         }
//                         column(No_PurchaseLine; "No.")
//                         {
//                         }
//                         column(LineNo_PurchaseLine; "Line No.")
//                         {
//                         }
//                         column(OEDescription3_PurchaseLine; ItemDescription)
//                         {
//                         }
//                         // column(OEDescription3_PurchaseLine; "OE Description 3")
//                         // {
//                         // }
//                         column(ExpectedReceiptDate_PurchaseLine; "Expected Receipt Date")
//                         {
//                         }
//                         column(Quantity_PurchaseLine; Quantity)
//                         {
//                         }
//                         column(UnitofMeasure_PurchaseLine; "Unit of Measure")
//                         {
//                         }
//                         column(DirectUnitCost_PurchaseLine; "Direct Unit Cost")
//                         {
//                         }
//                         column(LineDiscount_PurchaseLine; "Line Discount %")
//                         {
//                         }
//                         column(LineAmount_PurchaseLine; "Line Amount")
//                         {
//                         }
//                         column(HSNSACCode_PurchaseLine; 'GIGIGIGIYG7')
//                         {
//                         }
//                         column(GSTPer_PurchaseLine; GSTPer)
//                         {
//                         }
//                         column(Type_PurchaseLine; "Type")
//                         {
//                         }
//                         trigger OnPreDataItem()
//                         begin
//                             SrNo := 0;
//                             SGSTAmt := 0;
//                             CGSTAmt := 0;
//                             IGSTAmt := 0;
//                             TotalLineAmount := 0;
//                             TotalAssessableValue := 0;
//                             TotalOrderValue := 0;
//                         end;

//                         trigger OnAfterGetRecord()
//                         // var
//                         //     TaxTransactionValue: Record "Tax Transaction Value";
//                         //     GSTSetup: Record "GST Setup";
//                         //     TDSSetup: Record "TDS Setup";
//                         // begin
//                             Clear(ItemDescription);

//                             if (Type <> Type::" ") and (Quantity = 0) then
//                                 CurrReport.Skip();

//                             // if Type <> Type::" " then begin
//                             //     SrNo += 1;
//                             //     ItemDescription := "OE Description 3"
//                             // end else
//                             //     ItemDescription := Description;

//                             // GSTPer := 0;
//                             // if not GSTSetup.Get() then
//                             //     exit;

//                             // if not TDSSetup.Get() then
//                             //     exit;
//                             // GetGSTAmounts(TaxTransactionValue, "Purchase Line", GSTSetup);
//                             // GetGSTCaptions(TaxTransactionValue, "Purchase Line", GSTSetup);
//                             // GetTDSAmount(TaxTransactionValue, "Purchase Line", TDSSetup);
//                             // TotalLineAmount += "Purchase Line"."Line Amount";
//                             // TotalAssessableValue += 00;

//                         end;

//                         trigger OnPostDataItem()
//                         begin
//                             TotalOrderValue := TotalLineAmount + TotalAssessableValue + SGSTAmt + CGSTAmt + IGSTAmt;
//                             InitTextVariable();
//                             if (PurchaseHeader."Currency Code" = 'USD') then
//                                 AmountInWordsCurrCode := NumberInWordsUSD(Round(TotalOrderValue, 0.01), '', 'USD');
//                             if (PurchaseHeader."Currency Code" = 'EUR') then
//                                 AmountInWordsCurrCode := NumberInWordsEUR(Round(TotalOrderValue, 0.01), '', 'EUR');
//                         end;
//                     }
//                     dataitem(POTermsandConditions; "OE PO Terms and Conditions")
//                     {
//                         DataItemLinkReference = PurchaseHeader;
//                         DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
//                         DataItemTableView = sorting("Document Type", "Document No.", Type, "Sorting Value");
//                         CalcFields = Description, "Description 2";
//                         column(Indentation; Indentation) { }
//                         column(DocumentType_OEPOTermsandConditions; "Document Type")
//                         {
//                         }
//                         column(DocumentNo_OEPOTermsandConditions; "Document No.")
//                         {
//                         }
//                         column(ParentLevel_OEPOTermsandConditions; "Parent Level")
//                         {
//                         }
//                         column(ReportLevel_OEPOTermsandConditions; "Report Level")
//                         {
//                         }
//                         column(Description_OEPOTermsandConditions; TCDescription)
//                         {
//                         }
//                         column(Description2_OEPOTermsandConditions; TCDescription2)
//                         {
//                         }
//                         column(SortingValue_POTermsandConditions; "Sorting Value")
//                         {
//                         }

//                         trigger OnPreDataItem()
//                         begin
//                             //terms and conditions
//                         end;

//                         trigger OnAfterGetRecord()
//                         begin
//                             Clear(TCDescription);
//                             Clear(TCDescription2);
//                             If POTermsandConditions.Description.HasValue() then begin
//                                 POTermsandConditions.Description.CreateInStream(MyInStream, TEXTENCODING::UTF8);
//                                 MyInStream.Read(TCDescription);
//                             end;
//                             If POTermsandConditions."Description 2".HasValue() then begin
//                                 POTermsandConditions."Description 2".CreateInStream(MyInStream, TEXTENCODING::UTF8);
//                                 MyInStream.Read(TCDescription2);
//                             end;
//                         end;
//                     }
//                     trigger OnPostDataItem()
//                     begin

//                     end;
//                 }
//                 trigger OnPreDataItem()
//                 begin
//                     NoOfLoops := Abs(NoOfCopies) + 1;
//                     CopyText := '';
//                     SetRange(Number, 1, NoOfLoops);
//                     OutputNo := 0;
//                 end;

//                 trigger OnAfterGetRecord()
//                 begin
//                     //copy
//                     if Number > 1 then
//                         CopyText := CopyLbl;
//                     OutputNo := OutputNo + 1;
//                 end;
//             }
//             trigger OnPreDataItem()
//             begin
//                 //Header
//                 Clear(OfficeLocationAddress);
//                 Clear(OfficeLocationAddress2);
//                 Clear(OfficeLocationCity);
//                 Clear(OfficeLocationStateName);
//                 Clear(OfficeLocationPhoneNo);
//                 Clear(OfficeLocationEmail);
//                 Clear(OfficeLocationPostCode);
//                 Clear(BilltoLocationPosAddress);
//                 Clear(BilltoLocationPosAddress2);
//                 Clear(BilltoLocationPosCity);
//                 Clear(BilltoLocationPosStateName);
//                 Clear(BilltoLocationPosPhoneNo);
//                 Clear(BilltoLocationPosEmail);
//                 Clear(BilltoLocationPosPostCode);
//                 Clear(SGSTAmt);
//                 Clear(CGSTAmt);
//                 Clear(IGSTAmt);
//                 Clear(GSTComponentCodeName);
//                 Clear(OfficeLocation);
//             end;

//             trigger OnAfterGetRecord()
//             begin
//                 if PurchaseHeader."Bill to-Location(POS)" <> '' then
//                     OfficeLocation := PurchaseHeader."Bill to-Location(POS)"
//                 else
//                     OfficeLocation := PurchaseHeader."Location Code";

//                 if OfficeLocationRec.Get(OfficeLocation) then begin
//                     OfficeLocationAddress := OfficeLocationRec.Address;
//                     OfficeLocationAddress2 := OfficeLocationRec."Address 2";
//                     OfficeLocationCity := OfficeLocationRec.City;
//                     if OfficeLocationState.Get(OfficeLocationRec."State Code") then
//                         OfficeLocationStateName := OfficeLocationState.Description;
//                     OfficeLocationPhoneNo := OfficeLocationRec."Phone No.";
//                     OfficeLocationEmail := OfficeLocationRec."E-Mail";
//                     OfficeLocationPostCode := OfficeLocationRec."Post Code";
//                 end;

//                 if BilltoLocationPos.Get(PurchaseHeader."Bill to-Location(POS)") then begin
//                     BilltoLocationPosAddress := BilltoLocationPos.Address;
//                     BilltoLocationPosAddress2 := BilltoLocationPos."Address 2";
//                     BilltoLocationPosCity := BilltoLocationPos.City;
//                     if BilltoLocationPosState.Get(BilltoLocationPos."State Code") then
//                         BilltoLocationPosStateName := BilltoLocationPosState.Description;
//                     BilltoLocationPosPhoneNo := BilltoLocationPos."Phone No.";
//                     BilltoLocationPosEmail := BilltoLocationPos."E-Mail";
//                     BilltoLocationPosPostCode := BilltoLocationPos."Post Code";
//                 end;

//                 if BuyfromVendor.Get(PurchaseHeader."Buy-from Vendor No.") then
//                     if BuyfromState.Get(BuyfromVendor."State Code") then;

//                 //if BuyfromContact.Get(PurchaseHeader."Buy-from Contact No.") then;
//                 if ShiptoLocationState.Get(PurchaseHeader."Location State Code") then;

//                 DimensionValue.Reset();
//                 DimensionValue.SetRange("Dimension Code", 'PROJECT');
//                 DimensionValue.SetRange(Code, PurchaseHeader."Shortcut Dimension 2 Code");
//                 if DimensionValue.FindFirst() then;

//                 if PurchaseHeader."Currency Code" <> '' then begin
//                     UnitPriceHeading := RateUnit_Lbl + '  (' + PurchaseHeader."Currency Code" + ')';
//                     BasicTotalHeading := BasicTotal_Lbl + '(' + PurchaseHeader."Currency Code" + ')';
//                 end else begin
//                     UnitPriceHeading := RateUnit_Lbl;
//                     BasicTotalHeading := BasicTotal_Lbl;
//                 end;
//                 AmendmentWorkNo := GetFormattedDocNo(PurchaseHeader);//DS::25032026
//                 AmendmentDate := GetLatestArchivedDate(PurchaseHeader);//DS::25032026
//                 AmendmentReason := GetArchiveReason(PurchaseHeader);//DS::25032026

//                 //DS::31032026 ++
//                 if "Location Code" <> '' then begin
//                     JobLRec.SetRange("Location Code", PurchaseHeader."Location Code");
//                     if JobLRec.FindFirst() then
//                         ProjectName := JobLRec."OE Project Name";
//                 end;
//                 GetUniqueIndentDetails(PurchaseHeader, IndentNosText, IndentDatesText);
//                 GetUniqueMTODetails(PurchaseHeader, MTONosText, MTODatesText);
//                 //DS::31032026 --

//                 //DS::13042026 ++
//                 if PurchaseHeader.Status = PurchaseHeader.Status::Open then
//                     ReportTitle := 'Draft - Work Order'
//                 else
//                     ReportTitle := 'Work Order';
//                 //DS::13042026 --
//             end;
//         }
//     }
//     requestpage
//     {
//         layout
//         {
//             area(Content)
//             {
//                 group(Options)
//                 {
//                     Caption = 'Options';
//                     field(NoOfCopy; NoOfCopies)
//                     {
//                         Caption = 'No. of Copies';
//                         ToolTip = 'Specifies the number of copies that need to be printed.';
//                         ApplicationArea = Basic, Suite;
//                     }
//                 }
//                 group(GroupName)
//                 {
//                     field(LineWise; ItemLineWise)
//                     {
//                         ApplicationArea = All;
//                         Caption = 'Show Line Wise';
//                         ToolTip = 'Show line wise data';
//                         Visible = false;
//                     }
//                 }
//             }
//         }

//     }

//     labels
//     {
//         Report_Lbl = 'Work Order';
//         OfficeAddress_Lbl = 'Office Address: ';
//         PhNo_Lbl = 'Ph. No.: ';
//         OfficeEmail_Lbl = 'Email: ';
//         CinNo_Lbl = 'CIN No.: ';//DS::04052026
//         Website_Lbl = 'Website: ';
//         VendorDetails_Lbl = 'Vendor Details';
//         StateName_Lbl = 'State Name';
//         StateCode_Lbl = 'State Code';
//         GSTIN_Lbl = 'GSTIN';
//         PanNo_Lbl = 'PAN No.';
//         ContactDetails_Lbl = 'Contact Details';
//         MobNo_Lbl = 'Mob. No.';
//         Email_Lbl = 'Email';
//         OrderNo_Lbl = 'Order No.';//DS::04052026
//         OrderDate_Lbl = 'Order Date';
//         AmendedWONo_lbl = 'Amended WO No.';//DS::04052026
//         AmendedWODate_lbl = 'Amended WO Date';
//         AmendedReason_lbl = 'Amended Reason';//DS::25032026 
//         RequisitionNo_lbl = 'Requisition No.';//DS::04052026
//         RequisitionDate_lbl = 'Requisition Date';
//         MTONo_lbl = 'MTO No.';
//         MTODate_lbl = 'MTO Date';
//         CommencementDate_lbl = 'Commencement Date';
//         CompletionDate_lbl = 'Completion Date';
//         TakingOverDate_lbl = 'Taking Over Date';
//         TransactionRef_Lbl = 'Transaction Ref.';
//         Project_Lbl = 'Project';
//         ShippingAddress_Lbl = 'Shipping/Consignee To Address';
//         BillingAddress_Lbl = 'Billing To Address';
//         Location_Lbl = 'Location';
//         ContactName_Lbl = 'Contact Name';
//         ContactNo_Lbl = 'Contact No.';
//         SrNo_Lbl = 'Sr. No.';
//         ItemCode_Lbl = 'Item Code';
//         DesriptionofService_Lbl = 'Desription of Service';
//         SACCode_Lbl = 'SAC Code';
//         OrderQty_Lbl = 'Order Qty.';//DS::04052026
//         UOM_Lbl = 'UOM';
//         RateUnit_Lbl = 'Rate';
//         Discountper_Lbl = 'Disc %';
//         GST_lbl = 'GST %';
//         BasicTotal_Lbl = 'Basic Total';
//         Amount_Lbl = 'Amount';
//         AssessableAmount_Lbl = 'Assessable Amount';
//         TotalOrderValue_Lbl = 'Total Order Value';
//         TotalOrderValueInWords_Lbl = 'Total Order Value (In Words): ';
//         Narration_Lbl = 'Narration:';
//         TermsConditions_Lbl = 'Terms and Conditions: ';
//         Preparedby_Lbl = 'Prepared By';
//         Checkedby_Lbl = 'Checked By';
//         AuthorizedSignature_Lbl = 'Authorized Signature';

//         AbadJurisdiction_Lbl = 'Ahmedabad Jurisdiction Only';
//         Page_Lbl = 'Page';
//         of_Lbl = 'of';
//         Notes_Lbl = 'Notes:';
//         SumOfTotalQtty = 'Sum of Total Qty.';//DS::30032026
//     }
//     trigger OnPreReport()
//     begin
//         CompanyInfo.Get();
//         CompanyInfo.CalcFields(Picture);
//         ItemLineWise := true;
//     end;

//     var
//         CompanyInfo: Record "Company Information";
//         BilltoLocationPos: Record Location;
//         OfficeLocationRec: Record Location;
//         BilltoLocationPosState: Record State;
//         OfficeLocationState: Record State;
//         ShiptoLocationState: Record State;
//         BuyfromVendor: Record Vendor;
//         BuyfromState: Record State;
//         DimensionValue: Record "Dimension Value";
//         JobLRec: Record "Job";//DS::31032026
//         ItemLineWise: Boolean;
//         OfficeLocation: Code[10];
//         OfficeLocationAddress: Text;
//         OfficeLocationAddress2: Text;
//         OfficeLocationCity: Text;
//         OfficeLocationStateName: Text;
//         OfficeLocationPhoneNo: Text[30];
//         OfficeLocationEmail: Text[80];
//         OfficeLocationPostCode: Code[20];
//         BilltoLocationPosAddress: Text;
//         BilltoLocationPosAddress2: Text;
//         BilltoLocationPosCity: Text;
//         BilltoLocationPosStateName: Text;
//         BilltoLocationPosPhoneNo: Text[30];
//         BilltoLocationPosEmail: Text[80];
//         AmendmentWorkNo: Text; //DS::25032026 
//         AmendmentDate: Date;//DS::25032026 
//         AmendmentReason: Text[1000];//DS::25032026 
//         ProjectName: Text[100];//DS::31032026
//         MTONosText: Text;//DS::31032026
//         MTODatesText: Text;//DS::31032026
//         IndentNosText: Text;
//         IndentDatesText: Text;
//         BilltoLocationPosPostCode: Code[20];
//         SrNo: Integer;
//         GSTPer: Decimal;
//         TotalLineAmount: Decimal;
//         TotalAssessableValue: Decimal;
//         SGSTAmt: Decimal;
//         CGSTAmt: Decimal;
//         IGSTAmt: Decimal;
//         TDSAmt: Decimal;
//         IGSTLbl: Label 'IGST';
//         SGSTLbl: Label 'SGST';
//         CGSTLbl: Label 'CGST';
//         CESSLbl: Label 'CESS';
//         GSTLbl: Label 'GST';
//         GSTCESSLbl: Label 'GST CESS';
//         GSTComponentCodeName: array[20] of Code[20];
//         TotalOrderValue: Decimal;
//         TCDescription: Text;
//         TCDescription2: Text;
//         MyInStream: InStream;
//         NoOfCopies: Integer;
//         CopyLbl: Label 'COPY';
//         CopyText: Text[30];
//         // NoOfCopy: Integer;
//         NoOfLoops: Integer;
//         OutputNo: Integer;
//         Text004_Lbl: Label 'Order %1', Comment = '%1 = copytext';
//         WholePart: Integer;
//         DecimalPart: Integer;
//         ItemDescription: Text[2048];
//         OnesText: array[20] of Text[90];
//         TensText: array[10] of Text[90];
//         ThousText: array[5] of Text[30];
//         ThoustxtINR: array[5] of Text[30];
//         AmountInWordsCurrCode: Text[300];
//         WholeInWords: Text;
//         ReportTitle: Text;//DS::13042026
//         DecimalInWords: Text[300];
//         AmountInWords: Text[300];
//         UnitPriceHeading: Text[30];
//         BasicTotalHeading: Text[30];
//         RateUnit_Lbl: Label 'Rate/Unit';
//         BasicTotal_Lbl: Label 'Basic Total';

//     local procedure GetGSTAmounts(TaxTransactionValue: Record "Tax Transaction Value"; PurchaseLine: Record "Purchase Line"; GSTSetup: Record "GST Setup")
//     var
//         ComponentName: Code[30];
//     begin
//         ComponentName := GetComponentName("Purchase Line", GSTSetup);

//         if (PurchaseLine.Type <> PurchaseLine.Type::" ") then begin
//             TaxTransactionValue.Reset();
//             TaxTransactionValue.SetRange("Tax Record ID", PurchaseLine.RecordId);
//             TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type");
//             TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
//             TaxTransactionValue.SetFilter(Percent, '<>%1', 0);
//             if TaxTransactionValue.FindSet() then
//                 repeat
//                     GSTPer += TaxTransactionValue.Percent;
//                     case TaxTransactionValue."Value ID" of
//                         6:
//                             SGSTAmt += Round(TaxTransactionValue.Amount, GetGSTRoundingPrecision(ComponentName));
//                         2:
//                             CGSTAmt += Round(TaxTransactionValue.Amount, GetGSTRoundingPrecision(ComponentName));
//                         3:
//                             IGSTAmt += Round(TaxTransactionValue.Amount, GetGSTRoundingPrecision(ComponentName));
//                     end;
//                 until TaxTransactionValue.Next() = 0;
//         end;
//     end;

//     local procedure GetGSTCaptions(TaxTransactionValue: Record "Tax Transaction Value";
//         PurchaseLine: Record "Purchase Line";
//         GSTSetup: Record "GST Setup")
//     begin
//         TaxTransactionValue.Reset();
//         TaxTransactionValue.SetRange("Tax Record ID", PurchaseLine.RecordId);
//         TaxTransactionValue.SetRange("Tax Type", GSTSetup."GST Tax Type");
//         TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
//         TaxTransactionValue.SetFilter(Percent, '<>%1', 0);
//         if TaxTransactionValue.FindSet() then
//             repeat
//                 case TaxTransactionValue."Value ID" of
//                     6:
//                         GSTComponentCodeName[6] := SGSTLbl;
//                     2:
//                         GSTComponentCodeName[2] := CGSTLbl;
//                     3:
//                         GSTComponentCodeName[3] := IGSTLbl;
//                 end;
//             until TaxTransactionValue.Next() = 0;
//     end;

//     local procedure GetComponentName(PurchaseLine: Record "Purchase Line";
//         GSTSetup: Record "GST Setup"): Code[30]
//     var
//         ComponentName: Code[30];
//     begin
//         if GSTSetup."GST Tax Type" = GSTLbl then
//             if PurchaseLine."GST Jurisdiction Type" = PurchaseLine."GST Jurisdiction Type"::Interstate then
//                 ComponentName := IGSTLbl
//             else
//                 ComponentName := CGSTLbl
//         else
//             if GSTSetup."Cess Tax Type" = GSTCESSLbl then
//                 ComponentName := CESSLbl;
//         exit(ComponentName)
//     end;

//     local procedure GetGSTRoundingPrecision(ComponentName: Code[30]): Decimal
//     var
//         TaxComponent: Record "Tax Component";
//         GSTSetup: Record "GST Setup";
//         GSTRoundingPrecision: Decimal;
//     begin
//         if not GSTSetup.Get() then
//             exit;
//         GSTSetup.TestField("GST Tax Type");

//         TaxComponent.SetRange("Tax Type", GSTSetup."GST Tax Type");
//         TaxComponent.SetRange(Name, ComponentName);
//         TaxComponent.FindFirst();
//         if TaxComponent."Rounding Precision" <> 0 then
//             GSTRoundingPrecision := TaxComponent."Rounding Precision"
//         else
//             GSTRoundingPrecision := 1;
//         exit(GSTRoundingPrecision);
//     end;

//     local procedure GetTDSAmount(TaxTransactionValue: Record "Tax Transaction Value";
//         PurchaseLine: Record "Purchase Line";
//         TDSSetup: Record "TDS Setup")
//     begin
//         if (PurchaseLine.Type <> PurchaseLine.Type::" ") then begin
//             TaxTransactionValue.Reset();
//             TaxTransactionValue.SetRange("Tax Record ID", PurchaseLine.RecordId);
//             TaxTransactionValue.SetRange("Tax Type", TDSSetup."Tax Type");
//             TaxTransactionValue.SetRange("Value Type", TaxTransactionValue."Value Type"::COMPONENT);
//             TaxTransactionValue.SetFilter(Percent, '<>%1', 0);
//             if TaxTransactionValue.FindSet() then
//                 repeat
//                     TDSAmt += TaxTransactionValue.Amount;
//                 until TaxTransactionValue.Next() = 0;
//         end;
//         TDSAmt := Round(TDSAmt, 1);
//     end;

//     procedure InitTextVariable()
//     begin
//         OnesText[1] := 'One';
//         OnesText[2] := 'Two';
//         OnesText[3] := 'Three';
//         OnesText[4] := 'Four';
//         OnesText[5] := 'Five';
//         OnesText[6] := 'Six';
//         OnesText[7] := 'Seven';
//         OnesText[8] := 'Eight';
//         OnesText[9] := 'Nine';
//         OnesText[10] := 'Ten';
//         OnesText[11] := 'Eleven';
//         OnesText[12] := 'Twelve';
//         OnesText[13] := 'Thirteen';
//         OnesText[14] := 'Fourteen';
//         OnesText[15] := 'Fifteen';
//         OnesText[16] := 'Sixteen';
//         OnesText[17] := 'Seventeen';
//         OnesText[18] := 'Eighteen';
//         OnesText[19] := 'Nineteen';

//         TensText[1] := '';
//         TensText[2] := 'Twenty';
//         TensText[3] := 'Thirty';
//         TensText[4] := 'Forty';
//         TensText[5] := 'Fifty';
//         TensText[6] := 'Sixty';
//         TensText[7] := 'Seventy';
//         TensText[8] := 'Eighty';
//         TensText[9] := 'Ninety';

//         ThousText[1] := 'Hundred';
//         ThousText[2] := 'Thousand';
//         ThousText[3] := 'Million';
//         ThousText[4] := 'Billion';
//         ThousText[5] := 'Trillion';

//         ThousTxtINR[1] := 'Hundred';
//         ThousTxtINR[2] := 'Thousand';
//         ThousTxtINR[3] := 'Lakhs';
//         ThoustxtINR[4] := 'Cr';
//     end;

//     procedure NumberInWordsUSD(number: Decimal; CurrencyName: Text[30]; DenomName: Text[30]): Text[300]
//     begin
//         WholePart := ROUND(ABS(number), 1, '<');
//         DecimalPart := ABS((ABS(number) - WholePart) * 100);

//         WholeInWords := NumberToWords(WholePart, CurrencyName);

//         IF DecimalPart <> 0 THEN BEGIN
//             DecimalInWords := NumberToWords(DecimalPart, 'Cents ');
//             if (CurrencyName = 'USD') or (CurrencyName = '') then
//                 WholeInWords := WholeInWords + 'Dollars and ' + DecimalInWords
//             Else
//                 WholeInWords := WholeInWords + ' and ' + DecimalInWords;
//         END Else
//             if (CurrencyName = 'USD') or (CurrencyName = '') then
//                 WholeInWords := WholeInWords + 'Dollars '
//             else
//                 WholeInWords := WholeInWords;

//         //AmountInWords := DenomName + ', ' + WholeInWords + 'Only';
//         AmountInWords := '**** ' + WholeInWords + 'Only';
//         EXIT(AmountInWords);
//     end;

//     procedure NumberToWords(number: Decimal; appendScale: Text[50]): Text[300]
//     var
//         numString: Text[300];
//         pow: Integer;
//         powStr: Text[50];
//         log: Integer;
//     begin
//         if PurchaseHeader."Currency Code" <> '' then begin
//             numString := '';
//             if number < 100 THEN
//                 if number < 20 THEN BEGIN
//                     if number <> 0 THEN numString := OnesText[number];
//                 END ELSE BEGIN
//                     numString := TensText[number DIV 10];
//                     if (number MOD 10) > 0 THEN
//                         numString := numString + ' ' + OnesText[number MOD 10];
//                 END
//             ELSE BEGIN
//                 pow := 0;
//                 powStr := '';
//                 IF number < 1000 THEN BEGIN // number is between 100 and 1000
//                     pow := 100;
//                     powStr := ThousText[1];
//                 END ELSE BEGIN // find the scale of the number
//                     log := ROUND(STRLEN(FORMAT(number DIV 1000)) / 3, 1, '>');
//                     pow := POWER(1000, log);
//                     powStr := ThousText[log + 1];
//                 END;

//                 numString := Format(NumberToWords(number DIV pow, powStr) + ' ' + NumberToWords(number MOD pow, ''));
//             END;

//             EXIT(Format(DELCHR(numString, '<>', ' ') + ' ' + appendScale));
//         end;
//     end;

//     procedure NumberInWordsEUR(number: Decimal; CurrencyName: Text[30]; DenomName: Text[30]): Text[300]
//     begin
//         WholePart := ROUND(ABS(number), 1, '<');
//         DecimalPart := ABS((ABS(number) - WholePart) * 100);

//         WholeInWords := NumberToWords(WholePart, CurrencyName);

//         IF DecimalPart <> 0 THEN BEGIN
//             DecimalInWords := NumberToWords(DecimalPart, 'Cents ');
//             if (CurrencyName = 'EUR') or (CurrencyName = '') then
//                 WholeInWords := WholeInWords + 'Euros and ' + DecimalInWords
//             Else
//                 WholeInWords := WholeInWords + ' and ' + DecimalInWords;
//         END Else
//             if (CurrencyName = 'EUR') or (CurrencyName = '') then
//                 WholeInWords := WholeInWords + 'Euros '
//             else
//                 WholeInWords := WholeInWords;

//         //AmountInWords := DenomName + ', ' + WholeInWords + 'Only';
//         AmountInWords := '**** ' + WholeInWords + 'Only';
//         EXIT(AmountInWords);
//     end;

//     //DS::25032026 ++
//     local procedure GetFormattedDocNo(PurchHeader: Record "Purchase Header"): Text
//     var
//         VersionCount: Integer;
//     begin
//         PurchHeader.CalcFields("No. of Archived Versions");
//         VersionCount := PurchHeader."No. of Archived Versions" - 1;
//         if VersionCount <= 0 then
//             exit('')
//         else
//             exit(PurchHeader."No." + '-' + Format(VersionCount));
//     end;

//     local procedure GetLatestArchivedDate(PurchHeader: Record "Purchase Header"): Date
//     var
//         PurchHeaderArchive: Record "Purchase Header Archive";
//     begin
//         PurchHeader.CalcFields("No. of Archived Versions");
//         if PurchHeader."No. of Archived Versions" <= 1 then
//             exit(0D);
//         PurchHeaderArchive.SetRange("Document Type", PurchHeader."Document Type");
//         PurchHeaderArchive.SetRange("No.", PurchHeader."No.");
//         if PurchHeaderArchive.FindLast() then
//             exit(PurchHeaderArchive."Date Archived")
//         else
//             exit(0D);
//     end;

//     local procedure GetArchiveReason(PurchHeader: Record "Purchase Header"): Text[1000]
//     var
//         OEReopenReasonHistoryRec: Record "OE ReOpen Reason History";
//     begin
//         PurchHeader.CalcFields("No. of Archived Versions");
//         if PurchHeader."No. of Archived Versions" <= 1 then
//             exit('');
//         OEReopenReasonHistoryRec.SetRange("Transaction Type", OEReopenReasonHistoryRec."Transaction Type"::"Purchase Order");
//         OEReopenReasonHistoryRec.SetRange("Document No.", PurchHeader."No.");
//         if OEReopenReasonHistoryRec.FindFirst() then
//             if OEReopenReasonHistoryRec.Remarks <> '' then
//                 exit(OEReopenReasonHistoryRec."Reason Details" + ' - ' + OEReopenReasonHistoryRec.Remarks)
//             else
//                 exit(OEReopenReasonHistoryRec."Reason Details");
//         exit('');
//     end;
//     //DS::25032026 --

//     //DS::31032026 ++
//     local procedure GetUniqueIndentDetails(PurchHeader: Record "Purchase Header"; var ResultIndentNos: Text; var ResultIndentDates: Text)
//     var
//         PurchLineRec: Record "Purchase Line";
//         OEIndentLineRec: Record "OE Indent Line";
//         IndentNoList: List of [Text];
//         IndentDateList: List of [Text];
//         FormattedDate: Text;
//         NoCount: Integer;
//         DateCount: Integer;
//     begin
//         ResultIndentNos := '';
//         ResultIndentDates := '';
//         Clear(IndentNoList);
//         Clear(IndentDateList);
//         NoCount := 0;
//         DateCount := 0;
//         PurchLineRec.Reset();
//         PurchLineRec.SetRange("Document Type", PurchHeader."Document Type");
//         PurchLineRec.SetRange("Document No.", PurchHeader."No.");
//         PurchLineRec.SetFilter("OE Indent No.", '<>%1', '');
//         if PurchLineRec.FindSet() then
//             repeat
//                 if (not IndentNoList.Contains(PurchLineRec."OE Indent No.")) and (NoCount < 3) then begin
//                     IndentNoList.Add(PurchLineRec."OE Indent No.");
//                     NoCount += 1;
//                     if ResultIndentNos = '' then
//                         ResultIndentNos := PurchLineRec."OE Indent No."
//                     else
//                         ResultIndentNos += ', ' + PurchLineRec."OE Indent No.";
//                     if NoCount = 3 then
//                         ResultIndentNos += ' ...';
//                 end;
//                 OEIndentLineRec.Reset();
//                 OEIndentLineRec.SetRange("Document No.", PurchLineRec."OE Indent No.");
//                 OEIndentLineRec.SetRange("No.", PurchLineRec."No.");
//                 OEIndentLineRec.SetRange("Document Type", PurchLineRec."OE Indent Type");
//                 if OEIndentLineRec.FindFirst() then
//                     if OEIndentLineRec."Indent Date" <> 0D then begin
//                         FormattedDate := Format(OEIndentLineRec."Indent Date");
//                         if (not IndentDateList.Contains(FormattedDate)) and (DateCount < 3) then begin
//                             IndentDateList.Add(FormattedDate);
//                             DateCount += 1;
//                             if ResultIndentDates = '' then
//                                 ResultIndentDates := FormattedDate
//                             else
//                                 ResultIndentDates += ', ' + FormattedDate;
//                             if DateCount = 3 then
//                                 ResultIndentDates += ' ...';
//                         end;
//                     end;
//             until PurchLineRec.Next() = 0;
//     end;

//     local procedure GetUniqueMTODetails(PurchHeader: Record "Purchase Header"; var ResultMTONos: Text; var ResultMTODates: Text)
//     var
//         PurchLineRec: Record "Purchase Line";
//         JobRec: Record Job;
//         MTONoList: List of [Text];
//         MTODateList: List of [Text];
//         FormattedDate: Text;
//         NoCount: Integer;
//         DateCount: Integer;
//     begin
//         ResultMTONos := '';
//         ResultMTODates := '';
//         Clear(MTONoList);
//         Clear(MTODateList);
//         NoCount := 0;
//         DateCount := 0;

//         PurchLineRec.Reset();
//         PurchLineRec.SetRange("Document Type", PurchHeader."Document Type");
//         PurchLineRec.SetRange("Document No.", PurchHeader."No.");
//         PurchLineRec.SetFilter("OE MTO No.", '<>%1', '');

//         if PurchLineRec.FindSet() then
//             repeat
//                 if (not MTONoList.Contains(PurchLineRec."OE MTO No.")) and (NoCount < 3) then begin
//                     MTONoList.Add(PurchLineRec."OE MTO No.");
//                     NoCount += 1;
//                     if ResultMTONos = '' then
//                         ResultMTONos := PurchLineRec."OE MTO No."
//                     else
//                         ResultMTONos += ', ' + PurchLineRec."OE MTO No.";
//                     if NoCount = 3 then
//                         ResultMTONos += ' ...';
//                 end;
//                 JobRec.Reset();
//                 JobRec.SetRange("No.", PurchLineRec."OE MTO No.");
//                 if JobRec.FindFirst() then
//                     if JobRec."Creation Date" <> 0D then begin
//                         FormattedDate := Format(JobRec."Creation Date");
//                         if (not MTODateList.Contains(FormattedDate)) and (DateCount < 3) then begin
//                             MTODateList.Add(FormattedDate);
//                             DateCount += 1;
//                             if ResultMTODates = '' then
//                                 ResultMTODates := FormattedDate
//                             else
//                                 ResultMTODates += ', ' + FormattedDate;
//                             if DateCount = 3 then
//                                 ResultMTODates += ' ...';
//                         end;
//                     end;
//             until PurchLineRec.Next() = 0;
//     end;
//     //DS::31032026 --
// }