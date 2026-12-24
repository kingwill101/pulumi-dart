import 'package:pulumi/pulumi.dart' as pulumi;

/// This defines whether the entity being created is primary or affiliate. Supported values: primary, affiliate. Validation: Required, must match one of the 2 values.
enum DiscountEntityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primary("Primary"),
  affiliate("Affiliate");

  static DiscountEntityType fromValue(String value) => switch (value) {
    "Primary" => .primary,
    "Affiliate" => .affiliate,
    _ => throw ArgumentError('Unknown DiscountEntityType value: $value'),
  };
}
