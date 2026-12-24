import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the product type of the license.
enum LicenseProfileProductType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindowsServer("WindowsServer"),
  valueWindowsIoTEnterprise("WindowsIoTEnterprise");

  static LicenseProfileProductType fromValue(String value) => switch (value) {
    "WindowsServer" => .valueWindowsServer,
    "WindowsIoTEnterprise" => .valueWindowsIoTEnterprise,
    _ => throw ArgumentError('Unknown LicenseProfileProductType value: $value'),
  };
}
