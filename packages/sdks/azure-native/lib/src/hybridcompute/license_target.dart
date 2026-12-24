import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the license target server.
enum LicenseTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindowsServer2012("Windows Server 2012"),
  valueWindowsServer2012R2("Windows Server 2012 R2");

  static LicenseTarget fromValue(String value) => switch (value) {
    "Windows Server 2012" => .valueWindowsServer2012,
    "Windows Server 2012 R2" => .valueWindowsServer2012R2,
    _ => throw ArgumentError('Unknown LicenseTarget value: $value'),
  };
}
