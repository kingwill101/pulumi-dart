import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the license type indicating the caller has already acquired licenses for the Dev Boxes that will be created.
enum LicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindowsClient("Windows_Client");

  static LicenseType fromValue(String value) => switch (value) {
    "Windows_Client" => .valueWindowsClient,
    _ => throw ArgumentError('Unknown LicenseType value: $value'),
  };
}
