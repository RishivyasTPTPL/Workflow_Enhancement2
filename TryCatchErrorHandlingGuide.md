# AL Try/Catch Error Handling

AL does not have `try` / `catch` syntax like C#.

Use a `[TryFunction]` procedure instead. When the procedure raises an error, Business Central returns `false` to the caller instead of stopping the session. The caller can then read the error with `GetLastErrorText()`.

## Pattern

```al
ClearLastError();

if TryDoSomething() then
    Message('Success')
else
    Message('Error caught: %1', GetLastErrorText());
```

```al
[TryFunction]
local procedure TryDoSomething()
begin
    Error('Something failed.');
end;
```

## Example Added In This Project

Object added:

```al
codeunit 90107 "Try Catch Error Handling"
```

It includes this public procedure:

```al
procedure ValidateCustomerEmail(CustomerNo: Code[20]): Boolean
```

It calls a local `[TryFunction]`:

```al
[TryFunction]
local procedure TryValidateCustomerEmail(CustomerNo: Code[20]; var Customer: Record Customer)
```

If the selected customer has no email address, the try function raises:

```al
Error(CustomerEmailRequiredErr, Customer."No.");
```

The caller catches it like this:

```al
if TryValidateCustomerEmail(CustomerNo, Customer) then
    Message(CustomerEmailValidMsg, Customer."No.", Customer."E-Mail")
else
    Message(CaughtErrorMsg, GetLastErrorText());
```

## How To Run

Open a Customer Card and choose:

```text
Customer Status > Try Error Handling
```

If the customer has an email address, you will see a success message.

If the email address is blank, the error is caught and shown as a handled message instead of stopping the page action.

## Important Notes

- `[TryFunction]` procedures should not declare a Boolean return type. AL treats the call result as Boolean automatically.
- Use `ClearLastError()` before the call when you plan to read `GetLastErrorText()`.
- Keep database writes outside try functions when possible. Try functions are best for validation, reads, external calls, and operations where you deliberately handle failures.
