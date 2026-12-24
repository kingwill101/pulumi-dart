import 'package:pulumi/pulumi.dart' as pulumi;

/// The plan this capacity commitment is converted to after commitment_end_time passes. Once the plan is changed, committed period is extended according to commitment plan. Only applicable for ANNUAL commitments.
enum CapacityCommitmentRenewalPlanBigqueryreservationV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  commitmentPlanUnspecified("COMMITMENT_PLAN_UNSPECIFIED"),
  flex("FLEX"),
  trial("TRIAL"),
  monthly("MONTHLY"),
  annual("ANNUAL");

  static CapacityCommitmentRenewalPlanBigqueryreservationV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "COMMITMENT_PLAN_UNSPECIFIED" => .commitmentPlanUnspecified,
    "FLEX" => .flex,
    "TRIAL" => .trial,
    "MONTHLY" => .monthly,
    "ANNUAL" => .annual,
    _ => throw ArgumentError(
      'Unknown CapacityCommitmentRenewalPlanBigqueryreservationV1beta1 value: $value',
    ),
  };
}
