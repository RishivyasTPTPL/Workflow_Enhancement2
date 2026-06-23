# Text Encode Decode Practice

Objects added:

```al
codeunit 90112 "Text Encode Decode Mgt."
page 90113 "Text Encode Decode"
```

The codeunit uses Business Central codeunit `"Base64 Convert"` to encode and decode text.

## How To Use

Open the page:

```text
Text Encode Decode
```

Then:

1. Enter plain text in `Input Text`.
2. Choose `Encode`.
3. The page fills `Encoded Text` and shows an encoded message.
4. Choose `Decode`.
5. The page fills `Decoded Text` and shows a decoded message.

You can also paste Base64 text directly into `Encoded Text` and choose `Decode`.

## Codeunit Functions

```al
procedure EncodeText(PlainText: Text): Text
```

Converts plain text to Base64.

```al
procedure DecodeText(EncodedText: Text): Text
```

Converts Base64 text back to plain text.

```al
procedure TryDecodeText(EncodedText: Text; var DecodedText: Text; var ErrorMessage: Text): Boolean
```

Safely decodes text and returns an error message when the encoded value is not valid Base64.
