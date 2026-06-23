page 90106 "Three Button Control"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Three Button Control';

    layout
    {
        area(Content)
        {
            usercontrol(ThreeButtons; "Three Button ControlAddIn")
            {
                ApplicationArea = All;


                trigger FirstButtonClicked()
                begin
                    CurrPage.ThreeButtons.ShowSalesOrders(GetSalesOrdersJson());
                end;

                trigger SecondButtonClicked()
                begin
                    CurrPage.ThreeButtons.ShowPurchaseOrders(GetPurchaseOrdersJson());
                end;

                trigger ThirdButtonClicked()
                begin
                    CurrPage.ThreeButtons.ShowTransferOrders(GetTransferOrdersJson());
                end;

                trigger TTEntryButtonClicked()
                begin
                    ShowTTEntryFormInControl();
                end;

                trigger ShowTTEntriesButtonClicked()
                begin
                    ShowTTEntriesInControl();
                end;

                trigger SubmitTTEntry(TTEntryJson: Text)
                begin
                    InsertTTEntry(TTEntryJson);
                    ShowTTEntriesInControl();
                end;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TTEntry)
            {
                ApplicationArea = All;
                Caption = 'TT Entry';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    ShowTTEntryFormInControl();
                end;
            }
            action(ShowTTEntries)
            {
                ApplicationArea = All;
                Caption = 'Show TT Entries';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    ShowTTEntriesInControl();
                end;
            }
        }
    }

    local procedure ShowTTEntryFormInControl()
    begin
        CurrPage.ThreeButtons.ShowTTEntryForm();
    end;

    local procedure ShowTTEntriesInControl()
    begin
        CurrPage.ThreeButtons.ShowTTEntries(GetTTEntriesJson());
    end;

    local procedure InsertTTEntry(TTEntryJsonText: Text)
    var
        TTEntry: Record "TT Entry";
        TTEntryJson: JsonObject;
        JsonToken: JsonToken;
        PostingDateText: Text;
        StatusText: Text;
        TTEntryStatusText: Text;
    begin
        TTEntryJson.ReadFrom(TTEntryJsonText);

        TTEntry.Init();
        TTEntry."Project Code" := CopyStr(GetJsonText(TTEntryJson, 'projectCode'), 1, MaxStrLen(TTEntry."Project Code"));
        TTEntry."Project Name" := CopyStr(GetJsonText(TTEntryJson, 'projectName'), 1, MaxStrLen(TTEntry."Project Name"));
        TTEntry."Project ID" := CopyStr(GetJsonText(TTEntryJson, 'projectId'), 1, MaxStrLen(TTEntry."Project ID"));
        TTEntry."Ticket ID" := CopyStr(GetJsonText(TTEntryJson, 'ticketId'), 1, MaxStrLen(TTEntry."Ticket ID"));
        TTEntry.Comments := CopyStr(GetJsonText(TTEntryJson, 'comments'), 1, MaxStrLen(TTEntry.Comments));
        TTEntry.Assignee := CopyStr(GetJsonText(TTEntryJson, 'assignee'), 1, MaxStrLen(TTEntry.Assignee));

        if TTEntryJson.Get('hoursSpent', JsonToken) then
            TTEntry."Hours Spent" := JsonToken.AsValue().AsDecimal();

        PostingDateText := GetJsonText(TTEntryJson, 'postingDate');
        if PostingDateText <> '' then
            TTEntry."Posting Date" := GetDateFromIsoText(PostingDateText)
        else
            TTEntry."Posting Date" := WorkDate();

        StatusText := GetJsonText(TTEntryJson, 'status');
        case StatusText of
            'Pending':
                TTEntry.Status := TTEntry.Status::Pending;
            'Completed':
                TTEntry.Status := TTEntry.Status::Completed;
            'Cancelled':
                TTEntry.Status := TTEntry.Status::Cancelled;
            else
                TTEntry.Status := TTEntry.Status::Completed;
        end;

        TTEntryStatusText := GetJsonText(TTEntryJson, 'ttEntryStatus');
        case TTEntryStatusText of
            'Open':
                TTEntry."TT Entry Status" := TTEntry."TT Entry Status"::Open;
            'Submitted':
                TTEntry."TT Entry Status" := TTEntry."TT Entry Status"::Submitted;
            'Approved':
                TTEntry."TT Entry Status" := TTEntry."TT Entry Status"::Approved;
            'Rejected':
                TTEntry."TT Entry Status" := TTEntry."TT Entry Status"::Rejected;
            else
                TTEntry."TT Entry Status" := TTEntry."TT Entry Status"::Submitted;
        end;

        TTEntry.Insert(true);
    end;

    local procedure GetJsonText(JsonObject: JsonObject; PropertyName: Text): Text
    var
        JsonToken: JsonToken;
    begin
        if not JsonObject.Get(PropertyName, JsonToken) then
            exit('');

        exit(JsonToken.AsValue().AsText());
    end;

    local procedure GetDateFromIsoText(IsoDateText: Text): Date
    var
        YearNo: Integer;
        MonthNo: Integer;
        DayNo: Integer;
    begin
        if StrLen(IsoDateText) <> 10 then
            exit(WorkDate());

        Evaluate(YearNo, CopyStr(IsoDateText, 1, 4));
        Evaluate(MonthNo, CopyStr(IsoDateText, 6, 2));
        Evaluate(DayNo, CopyStr(IsoDateText, 9, 2));
        exit(DMY2Date(DayNo, MonthNo, YearNo));
    end;

    local procedure GetSalesOrdersJson(): Text
    var
        SalesHeader: Record "Sales Header";
        SalesOrders: JsonArray;
        SalesOrder: JsonObject;
        SalesOrdersJson: Text;
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        if SalesHeader.FindSet() then
            repeat
                Clear(SalesOrder);
                SalesOrder.Add('no', SalesHeader."No.");
                SalesOrder.Add('sellToCustomerName', SalesHeader."Sell-to Customer Name");
                SalesOrder.Add('status', Format(SalesHeader.Status));
                SalesOrder.Add('postingDate', Format(SalesHeader."Posting Date"));
                SalesOrders.Add(SalesOrder);
            until SalesHeader.Next() = 0;

        SalesOrders.WriteTo(SalesOrdersJson);
        exit(SalesOrdersJson);
    end;

    local procedure GetPurchaseOrdersJson(): Text
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseOrders: JsonArray;
        PurchaseOrder: JsonObject;
        PurchaseOrdersJson: Text;
    begin
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        if PurchaseHeader.FindSet() then
            repeat
                Clear(PurchaseOrder);
                PurchaseOrder.Add('no', PurchaseHeader."No.");
                PurchaseOrder.Add('name', PurchaseHeader."Buy-from Vendor Name");
                PurchaseOrder.Add('status', Format(PurchaseHeader.Status));
                PurchaseOrder.Add('postingDate', Format(PurchaseHeader."Posting Date"));
                PurchaseOrders.Add(PurchaseOrder);
            until PurchaseHeader.Next() = 0;

        PurchaseOrders.WriteTo(PurchaseOrdersJson);
        exit(PurchaseOrdersJson);
    end;

    local procedure GetTransferOrdersJson(): Text
    var
        TransferHeader: Record "Transfer Header";
        TransferOrders: JsonArray;
        TransferOrder: JsonObject;
        TransferOrdersJson: Text;
    begin
        if TransferHeader.FindSet() then
            repeat
                Clear(TransferOrder);
                TransferOrder.Add('no', TransferHeader."No.");
                TransferOrder.Add('name', TransferHeader."Transfer-to Name");
                TransferOrder.Add('status', Format(TransferHeader.Status));
                TransferOrder.Add('postingDate', Format(TransferHeader."Posting Date"));
                TransferOrders.Add(TransferOrder);
            until TransferHeader.Next() = 0;

        TransferOrders.WriteTo(TransferOrdersJson);
        exit(TransferOrdersJson);
    end;

    local procedure GetTTEntriesJson(): Text
    var
        TTEntry: Record "TT Entry";
        TTEntries: JsonArray;
        TTEntryJson: JsonObject;
        TTEntriesJson: Text;
    begin
        TTEntry.SetCurrentKey("Entry No.");
        if TTEntry.FindSet() then
            repeat
                Clear(TTEntryJson);
                TTEntryJson.Add('entryNo', TTEntry."Entry No.");
                TTEntryJson.Add('projectCode', TTEntry."Project Code");
                TTEntryJson.Add('projectName', TTEntry."Project Name");
                TTEntryJson.Add('projectId', TTEntry."Project ID");
                TTEntryJson.Add('ticketId', TTEntry."Ticket ID");
                TTEntryJson.Add('comments', TTEntry.Comments);
                TTEntryJson.Add('hoursSpent', TTEntry."Hours Spent");
                TTEntryJson.Add('status', Format(TTEntry.Status));
                TTEntryJson.Add('postingDate', Format(TTEntry."Posting Date"));
                TTEntryJson.Add('assignee', TTEntry.Assignee);
                TTEntryJson.Add('ttEntryStatus', Format(TTEntry."TT Entry Status"));
                TTEntries.Add(TTEntryJson);
            until TTEntry.Next() = 0;

        TTEntries.WriteTo(TTEntriesJson);
        exit(TTEntriesJson);
    end;
}
