import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the priceable node pricing rule. Validation: Required. Supported values are fixedPriceLock, fixedListPrice, and priceCeiling.
enum DiscountRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fixedPriceLock("FixedPriceLock"),
  fixedListPrice("FixedListPrice"),
  priceCeiling("PriceCeiling");

  static DiscountRuleType fromValue(String value) => switch (value) {
    "FixedPriceLock" => .fixedPriceLock,
    "FixedListPrice" => .fixedListPrice,
    "PriceCeiling" => .priceCeiling,
    _ => throw ArgumentError('Unknown DiscountRuleType value: $value'),
  };
}
