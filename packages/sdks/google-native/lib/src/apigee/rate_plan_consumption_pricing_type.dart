import 'package:pulumi/pulumi.dart' as pulumi;

/// Pricing model used for consumption-based charges.
enum RatePlanConsumptionPricingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  consumptionPricingTypeUnspecified("CONSUMPTION_PRICING_TYPE_UNSPECIFIED"),
  fixedPerUnit("FIXED_PER_UNIT"),
  banded("BANDED"),
  tiered("TIERED"),
  stairstep("STAIRSTEP");

  static RatePlanConsumptionPricingType fromValue(String value) =>
      switch (value) {
        "CONSUMPTION_PRICING_TYPE_UNSPECIFIED" =>
          .consumptionPricingTypeUnspecified,
        "FIXED_PER_UNIT" => .fixedPerUnit,
        "BANDED" => .banded,
        "TIERED" => .tiered,
        "STAIRSTEP" => .stairstep,
        _ => throw ArgumentError(
          'Unknown RatePlanConsumptionPricingType value: $value',
        ),
      };
}
