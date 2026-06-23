page 90113 "Text Encode Decode"
{
    ApplicationArea = All;
    Caption = 'Text Encode Decode';
    PageType = Card;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Text';

                field(InputText; InputText)
                {
                    ApplicationArea = All;
                    Caption = 'Input Text';
                    MultiLine = true;
                    ToolTip = 'Specifies the plain text to encode.';
                }
                field(EncodedText; EncodedText)
                {
                    ApplicationArea = All;
                    Caption = 'Encoded Text';
                    MultiLine = true;
                    ToolTip = 'Specifies the Base64 encoded text. You can also paste encoded text here and choose Decode.';
                }
                field(DecodedText; DecodedText)
                {
                    ApplicationArea = All;
                    Caption = 'Decoded Text';
                    Editable = false;
                    MultiLine = true;
                    ToolTip = 'Specifies the decoded plain text.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(EncodeInputText)
            {
                ApplicationArea = All;
                Caption = 'Encode';
                ToolTip = 'Encode the input text to Base64.';

                trigger OnAction()
                var
                    TextEncodeDecodeMgt: Codeunit "Text Encode Decode Mgt.";
                begin
                    EncodedText := TextEncodeDecodeMgt.EncodeText(InputText);
                    Message(EncodedTextMsg, EncodedText);
                end;
            }
            action(DecodeEncodedText)
            {
                ApplicationArea = All;
                Caption = 'Decode';
                ToolTip = 'Decode the Base64 text.';

                trigger OnAction()
                var
                    TextEncodeDecodeMgt: Codeunit "Text Encode Decode Mgt.";
                    ErrorMessage: Text;
                begin
                    if TextEncodeDecodeMgt.TryDecodeText(EncodedText, DecodedText, ErrorMessage) then
                        Message(DecodedTextMsg, DecodedText)
                    else
                        Message(DecodeFailedMsg, ErrorMessage);
                end;
            }
            action(ClearText)
            {
                ApplicationArea = All;
                Caption = 'Clear';
                ToolTip = 'Clear all text fields.';

                trigger OnAction()
                begin
                    Clear(InputText);
                    Clear(EncodedText);
                    Clear(DecodedText);
                end;
            }
        }
    }

    var
        InputText: Text;
        EncodedText: Text;
        DecodedText: Text;
        EncodedTextMsg: Label 'Encoded text:\%1';
        DecodedTextMsg: Label 'Decoded text:\%1';
        DecodeFailedMsg: Label 'Decode failed:\%1';
}
