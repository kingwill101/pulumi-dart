import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of address based on its usage context.
enum AddressClassification(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shipping("Shipping"),
  site("Site");

  static AddressClassification fromValue(String value) => switch (value) {
    "Shipping" => .shipping,
    "Site" => .site,
    _ => throw ArgumentError('Unknown AddressClassification value: $value'),
  };
}
