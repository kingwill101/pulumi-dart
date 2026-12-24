import 'package:pulumi/pulumi.dart' as pulumi;

/// The plan this capacity commitment is converted to after commitment_end_time passes. Once the plan is changed, committed period is extended according to commitment plan. Only applicable for ANNUAL and TRIAL commitments.
enum CapacityCommitmentRenewalPlan(@override final String wireValue)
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

  static CapacityCommitmentRenewalPlan fromValue(String value) =>
      switch (value) {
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
        _ => throw ArgumentError(
          'Unknown CapacityCommitmentRenewalPlan value: $value',
        ),
      };
}
