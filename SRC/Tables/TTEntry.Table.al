table 90114 "TT Entry"
{
    Caption = 'TT Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Project Code"; Code[20])
        {
            Caption = 'Project Code';
        }
        field(3; "Project Name"; Text[100])
        {
            Caption = 'Project Name';
        }
        field(4; "Project ID"; Code[20])
        {
            Caption = 'Project ID';
        }
        field(5; "Ticket ID"; Code[30])
        {
            Caption = 'Ticket ID';
        }
        field(6; Comments; Text[2048])
        {
            Caption = 'Comments';
        }
        field(7; "Hours Spent"; Decimal)
        {
            Caption = 'Hours Spent';
            DecimalPlaces = 0 : 2;
        }
        field(8; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Pending,Completed,Cancelled;
            OptionCaption = 'Pending,Completed,Cancelled';
        }
        field(9; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(10; Assignee; Text[100])
        {
            Caption = 'Assignee';
        }
        field(11; "TT Entry Status"; Option)
        {
            Caption = 'TT Entry Status';
            OptionMembers = Open,Submitted,Approved,Rejected;
            OptionCaption = 'Open,Submitted,Approved,Rejected';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
