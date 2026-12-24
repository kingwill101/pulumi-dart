import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the state of the license.
enum LicenseState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActivated("Activated"),
  valueDeactivated("Deactivated");

  static LicenseState fromValue(String value) => switch (value) {
    "Activated" => .valueActivated,
    "Deactivated" => .valueDeactivated,
    _ => throw ArgumentError('Unknown LicenseState value: $value'),
  };
}
