import 'package:pulumi/pulumi.dart' as pulumi;

/// Capacity commitment commitment plan.
enum CapacityCommitmentPlanBigqueryreservationV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  commitmentPlanUnspecified("COMMITMENT_PLAN_UNSPECIFIED"),
  flex("FLEX"),
  trial("TRIAL"),
  monthly("MONTHLY"),
  annual("ANNUAL");

  static CapacityCommitmentPlanBigqueryreservationV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "COMMITMENT_PLAN_UNSPECIFIED" => .commitmentPlanUnspecified,
    "FLEX" => .flex,
    "TRIAL" => .trial,
    "MONTHLY" => .monthly,
    "ANNUAL" => .annual,
    _ => throw ArgumentError(
      'Unknown CapacityCommitmentPlanBigqueryreservationV1beta1 value: $value',
    ),
  };
}
