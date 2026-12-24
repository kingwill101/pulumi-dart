import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the credit
enum CreditStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  pending("Pending"),
  active("Active"),
  succeeded("Succeeded"),
  canceled("Canceled"),
  failed("Failed"),
  expired("Expired"),
  exhausted("Exhausted"),
  notStarted("NotStarted");

  static CreditStatus fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Pending" => .pending,
    "Active" => .active,
    "Succeeded" => .succeeded,
    "Canceled" => .canceled,
    "Failed" => .failed,
    "Expired" => .expired,
    "Exhausted" => .exhausted,
    "NotStarted" => .notStarted,
    _ => throw ArgumentError('Unknown CreditStatus value: $value'),
  };
}
