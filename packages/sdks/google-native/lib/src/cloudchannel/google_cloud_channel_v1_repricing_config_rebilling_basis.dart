import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The RebillingBasis to use for this bill. Specifies the relative cost based on repricing costs you will apply.
enum GoogleCloudChannelV1RepricingConfigRebillingBasis(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  rebillingBasisUnspecified("REBILLING_BASIS_UNSPECIFIED"),
  costAtList("COST_AT_LIST"),
  directCustomerCost("DIRECT_CUSTOMER_COST");

  static GoogleCloudChannelV1RepricingConfigRebillingBasis fromValue(
    String value,
  ) => switch (value) {
    "REBILLING_BASIS_UNSPECIFIED" => .rebillingBasisUnspecified,
    "COST_AT_LIST" => .costAtList,
    "DIRECT_CUSTOMER_COST" => .directCustomerCost,
    _ => throw ArgumentError(
      'Unknown GoogleCloudChannelV1RepricingConfigRebillingBasis value: $value',
    ),
  };
}
