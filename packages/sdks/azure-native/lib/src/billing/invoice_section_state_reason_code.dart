import 'package:pulumi/pulumi.dart' as pulumi;

/// Reason for the specified invoice section status.
enum InvoiceSectionStateReasonCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  other("Other"),
  pastDue("PastDue"),
  unusualActivity("UnusualActivity"),
  spendingLimitReached("SpendingLimitReached"),
  spendingLimitExpired("SpendingLimitExpired");

  static InvoiceSectionStateReasonCode fromValue(String value) =>
      switch (value) {
        "Other" => .other,
        "PastDue" => .pastDue,
        "UnusualActivity" => .unusualActivity,
        "SpendingLimitReached" => .spendingLimitReached,
        "SpendingLimitExpired" => .spendingLimitExpired,
        _ => throw ArgumentError(
          'Unknown InvoiceSectionStateReasonCode value: $value',
        ),
      };
}
