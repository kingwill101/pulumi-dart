import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of basis used to determine if spend has passed the threshold. Behavior defaults to CURRENT_SPEND if not set.
enum GoogleCloudBillingBudgetsV1ThresholdRuleSpendBasis(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  basisUnspecified("BASIS_UNSPECIFIED"),
  currentSpend("CURRENT_SPEND"),
  forecastedSpend("FORECASTED_SPEND");

  static GoogleCloudBillingBudgetsV1ThresholdRuleSpendBasis fromValue(
    String value,
  ) => switch (value) {
    "BASIS_UNSPECIFIED" => .basisUnspecified,
    "CURRENT_SPEND" => .currentSpend,
    "FORECASTED_SPEND" => .forecastedSpend,
    _ => throw ArgumentError(
      'Unknown GoogleCloudBillingBudgetsV1ThresholdRuleSpendBasis value: $value',
    ),
  };
}
