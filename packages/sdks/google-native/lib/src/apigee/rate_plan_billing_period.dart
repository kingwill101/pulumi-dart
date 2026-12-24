import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency at which the customer will be billed.
enum RatePlanBillingPeriod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  billingPeriodUnspecified("BILLING_PERIOD_UNSPECIFIED"),
  weekly("WEEKLY"),
  monthly("MONTHLY");

  static RatePlanBillingPeriod fromValue(String value) => switch (value) {
    "BILLING_PERIOD_UNSPECIFIED" => .billingPeriodUnspecified,
    "WEEKLY" => .weekly,
    "MONTHLY" => .monthly,
    _ => throw ArgumentError('Unknown RatePlanBillingPeriod value: $value'),
  };
}
