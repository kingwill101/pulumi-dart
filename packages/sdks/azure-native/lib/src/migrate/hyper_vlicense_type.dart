import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperV licence type.
enum HyperVLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  datacentre("Datacentre"),
  standard("Standard");

  static HyperVLicenseType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Datacentre" => .datacentre,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown HyperVLicenseType value: $value'),
  };
}
