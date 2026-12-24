import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server license type.
enum BillingPlan(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePAYG("PAYG"),
  valuePaid("Paid");

  static BillingPlan fromValue(String value) => switch (value) {
    "PAYG" => .valuePAYG,
    "Paid" => .valuePaid,
    _ => throw ArgumentError('Unknown BillingPlan value: $value'),
  };
}
