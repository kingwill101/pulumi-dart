import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type.
enum LicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNoLicenseType("NoLicenseType"),
  valueWindowsServer("WindowsServer");

  static LicenseType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "NoLicenseType" => .valueNoLicenseType,
    "WindowsServer" => .valueWindowsServer,
    _ => throw ArgumentError('Unknown LicenseType value: $value'),
  };
}
