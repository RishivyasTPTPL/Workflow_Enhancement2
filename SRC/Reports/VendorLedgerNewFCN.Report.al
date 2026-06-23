// report 90100 "Vendor Ledger New-FCN"
// {
//     // 
//     // RCS  Deep  16.02.09  New Object Created
//     // -----------------------------------------
//     DefaultLayout = RDLC;
//     ApplicationArea = all;
//     UsageCategory = ReportsAndAnalysis;
//     RDLCLayout = '.Src/Reports/Layouts/VendorLedgerNewFCN.rdl';
//     Caption = 'Vendor Ledger Test';

//     dataset
//     {
//         dataitem(Vendor; Vendor)
//         {
//             CalcFields = "Debit Amount (LCY)", "Credit Amount (LCY)";
//             DataItemTableView = SORTING("No.");
//             PrintOnlyIfDetail = true;
//             RequestFilterFields = "No.", "Date Filter", "Global Dimension 1 Filter", "Global Dimension 2 Filter", "Vendor Posting Group";
//             column(Vendor_GETFILTERS; Vendor.GETFILTERS)
//             {
//             }
//             column(PrintOnNewPageCounter; PrintOnNewPageCounter)
//             {
//             }
//             column(RGCompanyInformation_Name; RGCompanyInformation.Name)
//             {
//             }
//             column(For_the_period_from___FORMAT_RGFromDate_____to____FORMAT_RGToDate_; 'For the period from ' + FORMAT(RGFromDate) + '  to  ' + FORMAT(RGToDate))
//             {
//             }
//             column(RGCompanyInformation_Address_____RGCompanyInformation_City; RGCompanyInformation.Address + ' ' + RGCompanyInformation."Address 2" + ' ,  ' + RGCompanyInformation.City + ' - ' + RGCompanyInformation."Post Code")
//             {
//             }
//             column(UserName; UserName)
//             {
//             }
//             column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
//             {
//             }
//             column(Vendor_Vendor__No__; Vendor."No.")
//             {
//             }
//             column(UPPERCASE_Name_; UPPERCASE(Name))
//             {
//             }
//             column(Vendor_Address_____Vendor__Address_2_; Vendor.Address + ' ' + Vendor."Address 2")
//             {
//             }
//             column(RGFromDate; FORMAT(RGFromDate))
//             {
//             }
//             column(Vendor_Date_Filter; "Date Filter")
//             {
//             }
//             column(Vendor_Global_Dimension_1_Filter; "Global Dimension 1 Filter")
//             {
//             }
//             column(Vendor_Global_Dimension_2_Filter; "Global Dimension 2 Filter")
//             {
//             }
//             column(Vendor_ABS_RgOpeBalance; ABS(RgOpeningBalance))
//             {
//             }
//             column(Vendor_DrCrTextBalance; OpningDrCrTextBalance)
//             {
//             }
//             dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
//             {
//                 CalcFields = Amount, "Debit Amount", "Credit Amount", "Original Amount";
//                 DataItemLink = "Vendor No." = FIELD("No."),
//                                "Posting Date" = FIELD("Date Filter"),
//                                "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
//                                "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
//                                "Date Filter" = FIELD("Date Filter");
//                 DataItemTableView = SORTING("Vendor No.", "Posting Date", "Document No.")
//                                     WHERE(Reversed = FILTER(false));
//                 RequestFilterFields = "Document Type", "Currency Code";
//                 column(DocumentType_VendorLedgerEntry; "Vendor Ledger Entry"."Document Type")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__Vendor_No__; "Vendor No.")
//                 {
//                 }
//                 column(UPPERCASE_RgVendor_Name_______RgVendor_City_; UPPERCASE(RgVendor.Name + ',  ' + RgVendor.City))
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__Posting_Date_; FORMAT("Posting Date"))
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__Document_No__; "Vendor Ledger Entry"."Document No.")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_Description; Description)
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__External_Document_No__; "External Document No.")
//                 {
//                 }
//                 column(RGCehck_No__; "RGCehck No.")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__Document_Date_; FORMAT("Document Date"))
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__Clearnce_Date_; FORMAT("Clearnce Date"))
//                 {
//                 }
//                 column(Branch_____BranchName___Division_____DivisionName; 'Branch : ' + BranchName + ' Division : ' + DivisionName)
//                 {
//                 }
//                 column(Vendor_Ledger_Entry__User_ID_; "User ID")
//                 {
//                 }
//                 column(RUserName; RUserName)
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_Entry_No_; "Entry No.")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_Global_Dimension_1_Code; "Global Dimension 1 Code")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_Global_Dimension_2_Code; "Global Dimension 2 Code")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_Date_Filter; "Date Filter")
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_Transaction_No_; "Transaction No.")
//                 {
//                 }
//                 column(Userwise; Userwise)
//                 {
//                 }
//                 column(ChqTotal; ShowChequeTotal)
//                 {
//                 }
//                 column(ShowDimension; ShowDimension)
//                 {
//                 }
//                 column(DebitAmount; DebitAmount)
//                 {
//                 }
//                 column(CreditAmt; CreditAmt)
//                 {
//                 }
//                 column(DebitAmt; DebitAmt)
//                 {
//                 }
//                 column(ShowChequeTotalSHOWOUTPUT; ShowChequeTotalSHOWOUTPUT)
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_ABS_RgOpeBalance; ABS(RgOpeBalance))
//                 {
//                 }
//                 column(Vendor_Ledger_Entry_DrCrTextBalance; DrCrTextBalance)
//                 {
//                 }
//                 column(VLE_DebitAmountLCY; VLE_DebitAmountLCY)
//                 {
//                 }
//                 column(VLE_CreditAmountLCY; VLE_CreditAmountLCY)
//                 {
//                 }
//                 column(ClearnceDate; "Clearnce Date")
//                 {
//                 }
//                 dataitem(DataItem2149; "Detailed Vendor Ledg. Entry")
//                 {
//                     DataItemLink = "Vendor No." = FIELD("Vendor No."),
//                                    "Posting Date" = FIELD("Date Filter");
//                     DataItemTableView = SORTING("Vendor No.", "Posting Date", "Entry Type", "Currency Code")
//                                         WHERE("Entry Type" = FILTER('<>Initial Entry&<>Application'));
//                     column(Detailed_Vendor_Ledg__Entry__Entry_Type_; "Entry Type")
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg_ABS_RgOpeBalance; ABS(RgOpeBalance))
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg_DrCrTextBalance; DrCrTextBalance)
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg__Entry__Debit_Amount__LCY__; "Debit Amount")
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg__Entry__Credit_Amount__LCY__; "Credit Amount")
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg__Entry__Document_No__; "Document No.")
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg__Entry__Posting_Date_; FORMAT("Posting Date"))
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg__Entry_Entry_No_; "Entry No.")
//                     {
//                     }
//                     column(Detailed_Vendor_Ledg__Entry_Vendor_Ledger_Entry_No_; "Vendor Ledger Entry No.")
//                     {
//                     }
//                     column(ShowDetailEntry; ShowDetailEntry)
//                     {
//                     }
//                     column(Document_Type; "Document Type")
//                     {
//                     }
//                     column(DocumentNo_VendLedEnt_Posting_Date; FORMAT(VendLedEnt."Document No.") + '  Dt ' + FORMAT(VendLedEnt."Posting Date"))
//                     {
//                     }

//                     trigger OnAfterGetRecord()
//                     begin
//                         //Detailed Vendor Ledg. Entry, Body (1) - OnPreSection()
//                         RgOpeBalance := (RgOpeBalance + "Debit Amount") - "Credit Amount";
//                         VCrAmt := VCrAmt + "Credit Amount";
//                         VdrAmt := VdrAmt + "Debit Amount";
//                         DrCrTextBalance := '';
//                         IF RgOpeBalance > 0 THEN
//                             DrCrTextBalance := 'Dr';
//                         IF RgOpeBalance < 0 THEN
//                             DrCrTextBalance := 'Cr';
//                         VendLedEnt.GET("Vendor Ledger Entry No.");
//                     end;

//                     trigger OnPreDataItem()
//                     begin
//                         //CurrReport.CREATETOTALS(DebitAmt,CreditAmt,RgOpeBalance);
//                     end;
//                 }
//                 dataitem(DataItem5444; Integer)
//                 {
//                     DataItemTableView = SORTING(Number);
//                     column(Integer_ABS_RgOpeBalance; ABS(RgOpeBalance))
//                     {
//                     }
//                     column(Integer_DrCrTextBalance; DrCrTextBalance)
//                     {
//                     }
//                     column(Integer__Document_No__; "Vendor Ledger Entry"."Document No.")
//                     {
//                     }
//                     column(Integer__Posting_Date_; FORMAT("Vendor Ledger Entry"."Posting Date"))
//                     {
//                     }
//                     column(Integer_TDSAmt; TDSAmt)
//                     {
//                     }
//                     column(Integer_TDS__Description; 'TDS ' + "Vendor Ledger Entry".Description)
//                     {
//                     }
//                     column(Integer__External_Document_No__; "Vendor Ledger Entry"."External Document No.")
//                     {
//                     }
//                     column(Integer__Document_Date_; FORMAT("Vendor Ledger Entry"."Document Date"))
//                     {
//                     }
//                     column(Integer_Number; Number)
//                     {
//                     }

//                     trigger OnAfterGetRecord()
//                     begin
//                         IF TDSAmt <> 0 THEN BEGIN
//                             GLEntry.RESET;
//                             GLEntry.SETRANGE(GLEntry."Document Type", "Vendor Ledger Entry"."Document Type");
//                             GLEntry.SETRANGE(GLEntry."Posting Date", "Vendor Ledger Entry"."Posting Date");
//                             GLEntry.SETRANGE(GLEntry."Document No.", "Vendor Ledger Entry"."Document No.");


//                             // > MQJALSHA
//                             IF "Vendor Ledger Entry"."Document Type" <> "Vendor Ledger Entry"."Document Type"::Payment THEN
//                                 Int_DebitAmountLCY += TDSAmt;
//                             // < MQJALSHA

//                             DrCrTextBalance := '';
//                             IF RgOpeBalance > 0 THEN
//                                 DrCrTextBalance := 'Dr';
//                             IF RgOpeBalance < 0 THEN
//                                 DrCrTextBalance := 'Cr';

//                             Excelbuf.NewRow;
//                             Excelbuf.AddColumn("Vendor Ledger Entry"."Posting Date", FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Date);
//                             Excelbuf.AddColumn(FORMAT("Vendor Ledger Entry"."Document Type"), FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                             Excelbuf.AddColumn("Vendor Ledger Entry"."Document No.", FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Number);
//                             Excelbuf.AddColumn('TDS ' + "Vendor Ledger Entry".Description, FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                             Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                             Excelbuf.AddColumn(TDSAmt, FALSE, '', FALSE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                             Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                             Excelbuf.AddColumn(ABS(RgOpeBalance), FALSE, '', FALSE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                             Excelbuf.AddColumn(DrCrTextBalance, FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                             Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                         END;
//                         // < Integer, Body (1) - OnPreSection()

//                     end;

//                     trigger OnPreDataItem()
//                     begin
//                         SETRANGE(Number, 1);
//                         TDSDrAmt := 0;
//                         TDSCrAmt := 0;
//                     end;
//                 }
//                 dataitem(DataItem5326; "Posted Narration")
//                 {
//                     DataItemLink = "Entry No." = FIELD("Entry No.");
//                     DataItemTableView = SORTING("Entry No.", "Transaction No.", "Line No.")
//                                         ORDER(Ascending);
//                     column(Posted_Narration_Narration; Narration)
//                     {
//                     }
//                     column(Posted_Narration_Entry_No_; "Entry No.")
//                     {
//                     }
//                     column(Posted_Narration_Transaction_No_; "Transaction No.")
//                     {
//                     }
//                     column(Posted_Narration_Line_No_; "Line No.")
//                     {
//                     }

//                     trigger OnPreDataItem()
//                     begin
//                         IF NOT "Line Narration" THEN
//                             CurrReport.BREAK; //RV
//                     end;
//                 }
//                 dataitem("Posted Narration1"; "Posted Narration")
//                 {
//                     DataItemLink = "Transaction No." = FIELD("Transaction No.");
//                     DataItemTableView = SORTING("Entry No.", "Transaction No.", "Line No.")
//                                         ORDER(Ascending)
//                                         WHERE("Entry No." = FILTER(<> 0));
//                     column(Posted_Narration1_Narration; Narration)
//                     {
//                     }
//                     column(Posted_Narration1_Entry_No_; "Entry No.")
//                     {
//                     }
//                     column(Posted_Narration1_Transaction_No_; "Transaction No.")
//                     {
//                     }
//                     column(Posted_Narration1_Line_No_; "Line No.")
//                     {
//                     }

//                     trigger OnPreDataItem()
//                     begin
//                         IF NOT "Voucher Narration" THEN
//                             CurrReport.BREAK;
//                     end;
//                 }

//                 trigger OnAfterGetRecord()
//                 begin
//                     "RGCehck No." := '';
//                     RGBankAccLedgEntry.RESET;
//                     RGBankAccLedgEntry.SETRANGE("Posting Date", "Posting Date");
//                     RGBankAccLedgEntry.SETRANGE("Document Type", "Document Type");
//                     RGBankAccLedgEntry.SETRANGE("Document No.", "Document No.");
//                     RGBankAccLedgEntry.SETRANGE("Transaction No.", "Transaction No.");
//                     IF RGBankAccLedgEntry.FINDFIRST THEN
//                         "RGCehck No." := RGBankAccLedgEntry."Cheque No." + ' ' + FORMAT(RGBankAccLedgEntry."Cheque Date");

//                     CALCFIELDS(Amount, "Remaining Amount", "Amount (LCY)", "Remaining Amt. (LCY)");
//                     "Vendor Ledger Entry".CALCFIELDS(Amount, "Debit Amount", "Credit Amount", "Original Amount");
//                     VendLedgEntryExists := TRUE;

//                     IF ExcludeBalanceOnly THEN BEGIN
//                         IF NOT VendLedgEntryExists AND ((RgOpeBalance = 0) AND NOT ExcludeBalanceOnly) THEN BEGIN
//                             RgOpeBalance := 0;
//                             CurrReport.SKIP;
//                         END;
//                     END;

//                     RecUser.RESET;
//                     RecUser.SETRANGE(RecUser."User Name", "Vendor Ledger Entry"."User ID");
//                     IF RecUser.FINDFIRST THEN
//                         RUserName := RecUser."User Name";

//                     //Vendor Ledger Entry, Body (3) - OnPreSection()

//                     //RCS Dev RgOpeBalance := (RgOpeBalance + "Debit Amount (LCY)") - "Credit Amount (LCY)";
//                     TDSDrAmt := 0;
//                     TDSCrAmt := 0;
//                     TDSDescription := '';
//                     CreditAmt := 0;
//                     DebitAmt := 0;

//                     "Vendor Ledger Entry".CALCFIELDS("Vendor Ledger Entry"."Original Amount");
//                     IF "Vendor Ledger Entry"."Original Amount" > 0 THEN
//                         //DebitAmt := "Vendor Ledger Entry"."Original Amt. (LCY)";
//                         DebitAmt := "Vendor Ledger Entry"."Original Amount";
//                     IF "Vendor Ledger Entry"."Original Amount" < 0 THEN
//                         //CreditAmt := ABS("Vendor Ledger Entry"."Original Amt. (LCY)");
//                         CreditAmt := ABS("Vendor Ledger Entry"."Original Amount");

//                     Int_DebitAmountLCY += DebitAmt;

//                     IF DocumentNo <> "Vendor Ledger Entry"."Document No." THEN BEGIN
//                         CLEAR(VLE_DebitAmountLCY);
//                         CLEAR(VLE_CreditAmountLCY);
//                     END;

//                     DocumentNo := "Vendor Ledger Entry"."Document No.";

//                     VLE_DebitAmountLCY += DebitAmt;
//                     VLE_CreditAmountLCY += CreditAmt;

//                     TDSAmt := ABS("Vendor Ledger Entry"."Total TDS Including SHE CESS");

//                     IF TDSAmt > 0 THEN BEGIN
//                         IF "Vendor Ledger Entry"."Document Type" = "Vendor Ledger Entry"."Document Type"::Payment THEN BEGIN
//                             DebitAmt := DebitAmt - TDSAmt;
//                         END;
//                         IF "Vendor Ledger Entry"."Document Type" = "Vendor Ledger Entry"."Document Type"::Invoice THEN BEGIN
//                             CreditAmt := CreditAmt + TDSAmt;
//                         END;
//                     END;
//                     Int_CreditAmountLCY += CreditAmt;
//                     RgOpeBalance := (RgOpeBalance + DebitAmt) - CreditAmt;

//                     DrCrTextBalance := '';
//                     IF RgOpeBalance > 0 THEN
//                         DrCrTextBalance := 'Dr';
//                     IF RgOpeBalance < 0 THEN
//                         DrCrTextBalance := 'Cr';

//                     Excelbuf.NewRow;
//                     Excelbuf.AddColumn("Posting Date", FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Date);
//                     Excelbuf.AddColumn(FORMAT("Document Type"), FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn("Document No.", FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(Description, FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn("RGCehck No.", FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(DebitAmt, FALSE, '', FALSE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(CreditAmt, FALSE, '', FALSE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(ABS(RgOpeBalance), FALSE, '', FALSE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(DrCrTextBalance, FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn("Clearnce Date", FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Date);

//                     //Vendor Ledger Entry, Body (4) - OnPreSection()

//                     Rec_DimensionValue.RESET;
//                     Rec_DimensionValue.SETRANGE(Code, "Vendor Ledger Entry"."Global Dimension 1 Code");
//                     IF Rec_DimensionValue.FINDFIRST THEN BEGIN
//                         BranchName := Rec_DimensionValue.Name;
//                     END;

//                     Rec_DimensionValue.RESET;
//                     Rec_DimensionValue.SETRANGE(Code, "Vendor Ledger Entry"."Global Dimension 2 Code");
//                     IF Rec_DimensionValue.FINDFIRST THEN
//                         DivisionName := Rec_DimensionValue.Name;



//                     //  Vendor Ledger Entry, GroupFooter (6) - OnPreSection()
//                     //CurrReport.SHOWOUTPUT := CurrReport.TOTALSCAUSEDBY = FIELDNO("Document No.");
//                     ShowChequeTotalSHOWOUTPUT := TRUE;
//                     IF (ShowChequeTotal = FALSE) OR ("Vendor Ledger Entry"."Document Type" <> "Vendor Ledger Entry"."Document Type"::Payment) THEN//RV
//                         ShowChequeTotalSHOWOUTPUT := FALSE;
//                     //Vendor Ledger Entry, GroupFooter (7) - OnPreSection()

//                     //CurrReport.SHOWOUTPUT(FALSE);
//                     DrCrTextBalance := '';
//                     IF RgOpeBalance > 0 THEN
//                         DrCrTextBalance := 'Dr';
//                     IF RgOpeBalance < 0 THEN
//                         DrCrTextBalance := 'Cr';

//                     Int += 1;
//                     IF Int > 1 THEN
//                         CLEAR(RGCompanyInformation.Picture);
//                 end;

//                 trigger OnPreDataItem()
//                 begin
//                     VendLedgEntryExists := FALSE;
//                     CLEAR(DocumentNo);
//                 end;
//             }
//             dataitem("<Integer1>"; Integer)
//             {
//                 DataItemTableView = SORTING(Number)
//                                     WHERE(Number = CONST(1));
//                 column(Integer1__Number; Number)
//                 {
//                 }
//                 column(Integer1_DrCrTextBalance_Integer; DrCrTextBalance)
//                 {
//                 }
//                 column(Integer1_ABS_RgOpeBalance_Integer; ABS(RgOpeBalance))
//                 {
//                 }
//                 column(Integer1_DebitAmt; Int_DebitAmountLCY)
//                 {
//                 }
//                 column(Integer1_VdrAmt; VdrAmt)
//                 {
//                 }
//                 column(Integer1_VCrAmt; VCrAmt)
//                 {
//                 }
//                 column(Integer1_CreditAmt; Int_CreditAmountLCY)
//                 {
//                 }
//                 column(Integer1_Number; Number)
//                 {
//                 }

//                 trigger OnAfterGetRecord()
//                 begin
//                     IF ExcludeBalanceOnly THEN BEGIN
//                         IF NOT VendLedgEntryExists AND ((RgOpeBalance = 0) AND ExcludeBalanceOnly) THEN BEGIN
//                             CurrReport.SKIP;
//                         END;
//                     END;

//                     //<Integer1>, Body (1) - OnPreSection()

//                     Excelbuf.NewRow;
//                     Excelbuf.AddColumn('TOTAL:', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn(Int_DebitAmountLCY, FALSE, '', TRUE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(Int_CreditAmountLCY, FALSE, '', TRUE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(ABS(RgOpeBalance), FALSE, '', TRUE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(DrCrTextBalance, FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 end;

//                 trigger OnPreDataItem()
//                 begin
//                     SETRANGE(Number, 1);
//                 end;
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 // > MQBHUTRI
//                 RgOpeBalanceSum := 0;
//                 CreditAmtTotal := 0;
//                 DebitamtTotal := 0;
//                 Int_DebitAmountLCY := 0;
//                 Int_CreditAmountLCY := 0;
//                 RgOpeningBalance := 0;
//                 RgOpeBalance := 0;

//                 IF PrintOnlyOnePerPage THEN
//                     PrintOnNewPageCounter += 1;
//                 // < MQBHUTRI

//                 VCrAmt := 0;
//                 VdrAmt := 0;

//                 RGVendLedgerEntry.RESET;
//                 RGVendLedgerEntry.SETCURRENTKEY("Vendor No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
//                 RGVendLedgerEntry.SETRANGE("Vendor No.", "No.");
//                 RGVendLedgerEntry.SETFILTER("Posting Date", '%1..%2', 0D, CLOSINGDATE(GETRANGEMIN("Date Filter") - 1));
//                 IF GlobDim1 <> '' THEN
//                     RGVendLedgerEntry.SETFILTER("Global Dimension 1 Code", GlobDim1);
//                 IF GlobDim2 <> '' THEN
//                     RGVendLedgerEntry.SETFILTER("Global Dimension 2 Code", GlobDim2);

//                 IF RGVendLedgerEntry.FINDFIRST THEN BEGIN
//                     REPEAT
//                         //RGVendLedgerEntry.CALCFIELDS("Amount (LCY)");
//                         RGVendLedgerEntry.CALCFIELDS(Amount);
//                         // RgOpeBalance += RGVendLedgerEntry."Amount (LCY)";
//                         RgOpeBalance += RGVendLedgerEntry.Amount;
//                     UNTIL RGVendLedgerEntry.NEXT = 0;

//                     //-----------
//                     RgOpeBalance := 0;
//                     KdtlVendled.RESET;
//                     KdtlVendled.SETFILTER("Posting Date", '%1..%2', 0D, CLOSINGDATE(GETRANGEMIN("Date Filter") - 1));
//                     KdtlVendled.SETRANGE("Customer No.", "No.");
//                     IF KdtlVendled.FINDFIRST THEN BEGIN
//                         REPEAT
//                             //RgOpeBalance += KdtlVendled."Amount (LCY)";
//                             KdtlVendled.CALCFIELDS(Amount);
//                             RgOpeBalance += KdtlVendled.Amount;
//                         UNTIL KdtlVendled.NEXT = 0;
//                     END;

//                     //----------

//                     RgOpeningBalance := RgOpeBalance;

//                     DrCrTextBalance := '';
//                     IF RgOpeBalance > 0 THEN
//                         DrCrTextBalance := 'Dr';
//                     IF RgOpeBalance < 0 THEN
//                         DrCrTextBalance := 'Cr';
//                     OpningDrCrTextBalance := DrCrTextBalance;
//                 END;

//                 RgOpeBalanceSum := RgOpeBalance; //MQJALSHA

//                 Rec_User.RESET;
//                 Rec_User.SETRANGE("User Name", USERID);
//                 IF Rec_User.FINDFIRST THEN
//                     UserName := Rec_User."User Name";

//                 CurrReport.PRINTONLYIFDETAIL := NOT (ExcludeBalanceOnly AND (RgOpeBalance <> 0));

//                 //Vendor, Header (1) - OnPreSection()
//                 //keyur 06/11/2014
//                 IF ExportToExcel THEN BEGIN
//                     Excelbuf.NewRow;
//                     Excelbuf.AddColumn('From Date', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn(FORMAT(RGFromDate), FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Date);
//                     Excelbuf.AddColumn('To Date', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn(FORMAT(RGToDate), FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Date);
//                     Excelbuf.NewRow;
//                     Excelbuf.AddColumn('', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn(Vendor."No.", FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Number);
//                     Excelbuf.AddColumn(Vendor.Name, FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.NewRow;
//                     Excelbuf.AddColumn('Date', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Document Type', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Document No.', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Description', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Cheque No.', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Debit Amount', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Credit Amount', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Balance Amount', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Dr/Cr', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                     Excelbuf.AddColumn('Value Date', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 END;
//                 //keyur 06/11/2014//

//                 //Vendor, Body (2) - OnPreSection()
//                 Excelbuf.NewRow;
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('Opening Balance', FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn(ABS(RgOpeBalance), FALSE, '', TRUE, FALSE, FALSE, '#,##0.00', Excelbuf."Cell Type"::Number);
//                 Excelbuf.AddColumn(DrCrTextBalance, FALSE, '', TRUE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);
//                 Excelbuf.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', Excelbuf."Cell Type"::Text);

//                 //Vendor, Footer (3) - OnPreSection()
//                 DrCrTextBalance := '';
//                 IF RgOpeBalance > 0 THEN
//                     DrCrTextBalance := 'Dr';
//                 IF RgOpeBalance < 0 THEN
//                     DrCrTextBalance := 'Cr';
//             end;

//             trigger OnPreDataItem()
//             begin
//                 //CurrReport.CREATETOTALS(DebitAmt,CreditAmt,RgOpeBalance);
//                 PrintOnNewPageCounter := 1; //MQBHUTRI
//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//             area(content)
//             {
//                 group(Options)
//                 {
//                     field("Show Per Page"; PrintOnlyOnePerPage)
//                     {
//                     }
//                     field("Line Narration"; "Line Narration")
//                     {
//                         Caption = 'Line Narration';
//                     }
//                     field("Voucher Narration"; "Voucher Narration")
//                     {
//                         Caption = 'Voucher Narration';
//                     }
//                     field("Transaction Only"; ExcludeBalanceOnly)
//                     {
//                     }
//                     field("Show Dimension"; ShowDimension)
//                     {
//                     }
//                     field("Detailed Entry FX"; ShowDetailEntry)
//                     {
//                     }
//                     field("User Wise"; Userwise)
//                     {
//                     }
//                     field("With Reverse"; WithReverse)
//                     {
//                     }
//                     field("Cheque Total"; ShowChequeTotal)
//                     {
//                     }
//                     field("Export To Excel"; ExportToExcel)
//                     {
//                     }
//                 }
//             }
//         }

//         actions
//         {
//         }
//     }

//     labels
//     {
//         DateCaptionLbl = 'Date';
//         Doc__No_CaptionLbl = 'Doc. No.';
//         DescriptionCaptionLbl = 'Description';
//         Debit_AmountCaptionLbl = 'Debit Amount';
//         Credit_AmountCaptionLbl = 'Credit Amount';
//         Balance_AmountCaptionLbl = 'Balance Amount';
//         Vendor_LedgerCaptionLbl = 'Vendor Ledger';
//         Vendor_Inv__No__DateCaptionLbl = 'Vendor Inv. No. Date';
//         Cheque_No_CaptionLbl = 'Cheque No.';
//         CurrReport_PAGENOCaptionLbl = 'Page';
//         Vendor_No_CaptionLbl = 'Vendor No.';
//         Opening_BalanceCaptionLbl = 'Opening Balance';
//         TOTAL_CaptionLbl = 'TOTAL:';
//         Vendor_NameCaptionLbl = 'Vendor Name';
//         User_IdCaptionLbl = 'User Id';
//         Cheque_Total_CaptionLbl = 'Cheque Total:';
//         Clear_Date_CaptionLbl = 'Clearnce Date';
//         Clearnce_Date_captionlbl = 'Clearnce Date';
//     }

//     trigger OnInitReport()
//     begin
//         ShowDetailEntry := TRUE;
//     end;

//     trigger OnPostReport()
//     begin
//         // > MQBHUTRI UPGRADE PROCESS
//         // IF ExportToExcel THEN BEGIN
//         //   Excelbuf.CreateBook('','Customer Ledger');
//         //   //Excelbuf.CreateSheet('Customer Ledger','',COMPANYNAME,USERID);
//         //   Excelbuf.WriteSheet('',COMPANYNAME,USERID);
//         //   Excelbuf.CloseBook;
//         //   Excelbuf.OpenExcel;
//         //   Excelbuf.GiveUserControl;
//         //   END;//RV
//         if ExportToExcel then begin
//             Excelbuf.CreateNewBook('Customer Ledger');
//             Excelbuf.WriteSheet('Customer Ledger', CompanyName, UserId);
//             Excelbuf.CloseBook();
//             Excelbuf.SetFriendlyFilename('Customer Ledger');
//             Excelbuf.OpenExcel();
//         end;
//         // < MQBHUTRI UPGRADE PROCESS
//     end;

//     trigger OnPreReport()
//     begin
//         Int := 1;
//         RGCompanyInformation.GET;
//         //RCSRK START
//         RGCompanyInformation.CALCFIELDS(Picture);
//         //RCSRK END

//         DateFromDate := Vendor.GETFILTER("Date Filter");
//         RGFromDate := Vendor.GETRANGEMIN("Date Filter");
//         RGToDate := Vendor.GETRANGEMAX("Date Filter");

//         GlobDim1 := Vendor.GETFILTER("Global Dimension 1 Filter");
//         GlobDim2 := Vendor.GETFILTER("Global Dimension 2 Filter");
//     end;

//     var
//         RgVendor: Record vendor;
//         RGCompanyInformation: Record "Company Information";
//         RGVendLedgerEntry: Record "Vendor Ledger Entry";
//         RGDVendLedgerEntry: Record "Detailed Vendor Ledg. Entry";
//         RgOpeBalance: Decimal;
//         RGFromDate: Date;
//         RGToDate: Date;
//         TDSDrAmt: Decimal;
//         TDSCrAmt: Decimal;
//         GLEntry: Record "G/L Entry";
//         TDSDescription: Text[50];
//         TDSAmt: Decimal;
//         DebitAmt: Decimal;
//         CreditAmt: Decimal;
//         RGBankAccLedgEntry: Record "Bank Account Ledger Entry";
//         "RGCehck No.": Code[20];
//         DrCrTextBalance: Text[5];
//         "Line Narration": Boolean;
//         "Voucher Narration": Boolean;
//         DimensionCode1: Code[100];
//         DimensionCode2: Code[100];
//         Rec_DimensionValue: Record "Dimension Value";
//         VendLedgEntryExists: Boolean;
//         ExcludeBalanceOnly: Boolean;
//         GlobDim1: Code[100];
//         GlobDim2: Code[100];
//         DateFromDate: Text[100];
//         BranchName: Text[100];
//         DivisionName: Text[100];
//         AllDimendion: Text[100];
//         UserName: Text[50];
//         ShowDimension: Boolean;
//         ShowDetailEntry: Boolean;
//         PrintOnlyOnePerPage: Boolean;
//         tamt: Decimal;
//         VCrAmt: Decimal;
//         VdrAmt: Decimal;
//         RUserName: Text[50];
//         Userwise: Boolean;
//         ShowChequeTotal: Boolean;
//         WithReverse: Boolean;
//         Excelbuf: Record "Excel Buffer" temporary;
//         ExportToExcel: Boolean;
//         Rec_User: Record User;
//         RecUser: Record User;
//         VendorPerPage: Integer;
//         LastDocNo: Code[20];
//         DebitAmount: Decimal;
//         CreditAmount: Decimal;
//         RgOpeBalanceSum: Decimal;
//         CreditAmtTotal: Decimal;
//         DebitamtTotal: Decimal;
//         PrintOnNewPageCounter: Integer;
//         Txt0012: Label 'Detail';
//         Txt0013: Label 'Vendor Ledger';
//         Int: Integer;
//         Int_DebitAmountLCY: Decimal;
//         Int_CreditAmountLCY: Decimal;
//         RgOpeningBalance: Decimal;
//         OpningDrCrTextBalance: Text[5];
//         ShowChequeTotalSHOWOUTPUT: Boolean;
//         VLE_DebitAmountLCY: Decimal;
//         VLE_CreditAmountLCY: Decimal;
//         DocumentNo: Code[30];
//         KdtlVendled: Record 379;
//         VendLedEnt: Record "Vendor Ledger Entry";
// }

