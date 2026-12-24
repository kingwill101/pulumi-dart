import 'package:pulumi/pulumi.dart' as pulumi;

/// Capacity commitment commitment plan.
enum CapacityCommitmentPlan(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  commitmentPlanUnspecified("COMMITMENT_PLAN_UNSPECIFIED"),
  flex("FLEX"),
  flexFlatRate("FLEX_FLAT_RATE"),
  trial("TRIAL"),
  monthly("MONTHLY"),
  monthlyFlatRate("MONTHLY_FLAT_RATE"),
  annual("ANNUAL"),
  annualFlatRate("ANNUAL_FLAT_RATE"),
  threeYear("THREE_YEAR"),
  none("NONE");

  static CapacityCommitmentPlan fromValue(String value) => switch (value) {
    "COMMITMENT_PLAN_UNSPECIFIED" => .commitmentPlanUnspecified,
    "FLEX" => .flex,
    "FLEX_FLAT_RATE" => .flexFlatRate,
    "TRIAL" => .trial,
    "MONTHLY" => .monthly,
    "MONTHLY_FLAT_RATE" => .monthlyFlatRate,
    "ANNUAL" => .annual,
    "ANNUAL_FLAT_RATE" => .annualFlatRate,
    "THREE_YEAR" => .threeYear,
    "NONE" => .none,
    _ => throw ArgumentError('Unknown CapacityCommitmentPlan value: $value'),
  };
}
