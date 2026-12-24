import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of address.
enum AddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  residential("Residential"),
  commercial("Commercial");

  static AddressType fromValue(String value) => switch (value) {
    "None" => .none,
    "Residential" => .residential,
    "Commercial" => .commercial,
    _ => throw ArgumentError('Unknown AddressType value: $value'),
  };
}
