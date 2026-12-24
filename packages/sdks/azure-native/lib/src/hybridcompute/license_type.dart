import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the license resource.
enum LicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueESU("ESU");

  static LicenseType fromValue(String value) => switch (value) {
    "ESU" => .valueESU,
    _ => throw ArgumentError('Unknown LicenseType value: $value'),
  };
}
