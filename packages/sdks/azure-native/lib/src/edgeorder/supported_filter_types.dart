import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of product filter.
enum SupportedFilterTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shipToCountries("ShipToCountries"),
  doubleEncryptionStatus("DoubleEncryptionStatus");

  static SupportedFilterTypes fromValue(String value) => switch (value) {
    "ShipToCountries" => .shipToCountries,
    "DoubleEncryptionStatus" => .doubleEncryptionStatus,
    _ => throw ArgumentError('Unknown SupportedFilterTypes value: $value'),
  };
}
