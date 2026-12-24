import 'package:pulumi/pulumi.dart' as pulumi;

/// Commitment plan to consider when calculating costs for virtual machine insights and recommendations. If you are unsure which value to set, a 3 year commitment plan is often a good value to start with.
enum VirtualMachinePreferencesCommitmentPlanMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  commitmentPlanUnspecified("COMMITMENT_PLAN_UNSPECIFIED"),
  commitmentPlanNone("COMMITMENT_PLAN_NONE"),
  commitmentPlanOneYear("COMMITMENT_PLAN_ONE_YEAR"),
  commitmentPlanThreeYears("COMMITMENT_PLAN_THREE_YEARS");

  static VirtualMachinePreferencesCommitmentPlanMigrationcenterV1alpha1
  fromValue(String value) => switch (value) {
    "COMMITMENT_PLAN_UNSPECIFIED" => .commitmentPlanUnspecified,
    "COMMITMENT_PLAN_NONE" => .commitmentPlanNone,
    "COMMITMENT_PLAN_ONE_YEAR" => .commitmentPlanOneYear,
    "COMMITMENT_PLAN_THREE_YEARS" => .commitmentPlanThreeYears,
    _ => throw ArgumentError(
      'Unknown VirtualMachinePreferencesCommitmentPlanMigrationcenterV1alpha1 value: $value',
    ),
  };
}
