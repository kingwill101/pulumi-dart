import 'package:pulumi/pulumi.dart' as pulumi;

/// Commitment plan to consider when calculating costs for virtual machine insights and recommendations. If you are unsure which value to set, a 3 year commitment plan is often a good value to start with.
enum VmwareEnginePreferencesCommitmentPlanMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  commitmentPlanUnspecified("COMMITMENT_PLAN_UNSPECIFIED"),
  onDemand("ON_DEMAND"),
  commitment1YearMonthlyPayments("COMMITMENT_1_YEAR_MONTHLY_PAYMENTS"),
  commitment3YearMonthlyPayments("COMMITMENT_3_YEAR_MONTHLY_PAYMENTS"),
  commitment1YearUpfrontPayment("COMMITMENT_1_YEAR_UPFRONT_PAYMENT"),
  commitment3YearUpfrontPayment("COMMITMENT_3_YEAR_UPFRONT_PAYMENT");

  static VmwareEnginePreferencesCommitmentPlanMigrationcenterV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "COMMITMENT_PLAN_UNSPECIFIED" => .commitmentPlanUnspecified,
    "ON_DEMAND" => .onDemand,
    "COMMITMENT_1_YEAR_MONTHLY_PAYMENTS" => .commitment1YearMonthlyPayments,
    "COMMITMENT_3_YEAR_MONTHLY_PAYMENTS" => .commitment3YearMonthlyPayments,
    "COMMITMENT_1_YEAR_UPFRONT_PAYMENT" => .commitment1YearUpfrontPayment,
    "COMMITMENT_3_YEAR_UPFRONT_PAYMENT" => .commitment3YearUpfrontPayment,
    _ => throw ArgumentError(
      'Unknown VmwareEnginePreferencesCommitmentPlanMigrationcenterV1alpha1 value: $value',
    ),
  };
}
