import 'package:pulumi/pulumi.dart' as pulumi;

/// Commitment plan to consider when calculating costs for virtual machine insights and recommendations. If you are unsure which value to set, a 3 year commitment plan is often a good value to start with.
enum SoleTenancyPreferencesCommitmentPlanMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  commitmentPlanUnspecified("COMMITMENT_PLAN_UNSPECIFIED"),
  onDemand("ON_DEMAND"),
  commitment1Year("COMMITMENT_1_YEAR"),
  commitment3Year("COMMITMENT_3_YEAR");

  static SoleTenancyPreferencesCommitmentPlanMigrationcenterV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "COMMITMENT_PLAN_UNSPECIFIED" => .commitmentPlanUnspecified,
    "ON_DEMAND" => .onDemand,
    "COMMITMENT_1_YEAR" => .commitment1Year,
    "COMMITMENT_3_YEAR" => .commitment3Year,
    _ => throw ArgumentError(
      'Unknown SoleTenancyPreferencesCommitmentPlanMigrationcenterV1alpha1 value: $value',
    ),
  };
}
