import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type for Linux VM's.
enum LinuxLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNoLicenseType("NoLicenseType"),
  valueLinuxServer("LinuxServer");

  static LinuxLicenseType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "NoLicenseType" => .valueNoLicenseType,
    "LinuxServer" => .valueLinuxServer,
    _ => throw ArgumentError('Unknown LinuxLicenseType value: $value'),
  };
}
