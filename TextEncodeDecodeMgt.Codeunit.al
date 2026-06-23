codeunit 90112 "Text Encode Decode Mgt."
{

    procedure EncodeText(PlainText: Text): Text
    var
        Base64Convert: Codeunit "Base64 Convert";
    begin
        if PlainText = '' then
            Error(TextRequiredErr);

        exit(Base64Convert.ToBase64(PlainText));
    end;

    procedure DecodeText(EncodedText: Text): Text
    var
        Base64Convert: Codeunit "Base64 Convert";
    begin
        if EncodedText = '' then
            Error(EncodedTextRequiredErr);

        exit(Base64Convert.FromBase64(EncodedText));
    end;

    procedure TryDecodeText(EncodedText: Text; var DecodedText: Text; var ErrorMessage: Text): Boolean
    begin
        ClearLastError();
        Clear(DecodedText);
        Clear(ErrorMessage);

        if TryDecodeBase64Text(EncodedText, DecodedText) then
            exit(true);

        ErrorMessage := GetLastErrorText();
        exit(false);
    end;

    [TryFunction]
    local procedure TryDecodeBase64Text(EncodedText: Text; var DecodedText: Text)
    begin
        DecodedText := DecodeText(EncodedText);
    end;

    var
        TextRequiredErr: Label 'Enter text to encode.';
        EncodedTextRequiredErr: Label 'Enter encoded text to decode.';
}
