import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes how a reseller will be billed.
enum GoogleCloudChannelV1RenewalSettingsPaymentPlan(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  paymentPlanUnspecified("PAYMENT_PLAN_UNSPECIFIED"),
  commitment("COMMITMENT"),
  flexible("FLEXIBLE"),
  free("FREE"),
  trial("TRIAL"),
  offline("OFFLINE");

  static GoogleCloudChannelV1RenewalSettingsPaymentPlan fromValue(
    String value,
  ) => switch (value) {
    "PAYMENT_PLAN_UNSPECIFIED" => .paymentPlanUnspecified,
    "COMMITMENT" => .commitment,
    "FLEXIBLE" => .flexible,
    "FREE" => .free,
    "TRIAL" => .trial,
    "OFFLINE" => .offline,
    _ => throw ArgumentError(
      'Unknown GoogleCloudChannelV1RenewalSettingsPaymentPlan value: $value',
    ),
  };
}
