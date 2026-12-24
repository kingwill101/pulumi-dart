import 'package:pulumi/pulumi.dart' as pulumi;

/// different billing cycles like MONTHLY/WEEKLY
enum BillingCycle(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWEEKLY("WEEKLY"),
  valueMONTHLY("MONTHLY");

  static BillingCycle fromValue(String value) => switch (value) {
    "WEEKLY" => .valueWEEKLY,
    "MONTHLY" => .valueMONTHLY,
    _ => throw ArgumentError('Unknown BillingCycle value: $value'),
  };
}
