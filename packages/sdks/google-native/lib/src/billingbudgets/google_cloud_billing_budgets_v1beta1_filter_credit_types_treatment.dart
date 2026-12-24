import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. If not set, default behavior is `INCLUDE_ALL_CREDITS`.
enum GoogleCloudBillingBudgetsV1beta1FilterCreditTypesTreatment(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  creditTypesTreatmentUnspecified("CREDIT_TYPES_TREATMENT_UNSPECIFIED"),
  includeAllCredits("INCLUDE_ALL_CREDITS"),
  excludeAllCredits("EXCLUDE_ALL_CREDITS"),
  includeSpecifiedCredits("INCLUDE_SPECIFIED_CREDITS");

  static GoogleCloudBillingBudgetsV1beta1FilterCreditTypesTreatment fromValue(
    String value,
  ) => switch (value) {
    "CREDIT_TYPES_TREATMENT_UNSPECIFIED" => .creditTypesTreatmentUnspecified,
    "INCLUDE_ALL_CREDITS" => .includeAllCredits,
    "EXCLUDE_ALL_CREDITS" => .excludeAllCredits,
    "INCLUDE_SPECIFIED_CREDITS" => .includeSpecifiedCredits,
    _ => throw ArgumentError(
      'Unknown GoogleCloudBillingBudgetsV1beta1FilterCreditTypesTreatment value: $value',
    ),
  };
}
