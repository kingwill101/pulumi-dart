import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type to use for Windows VMs. See [Azure Hybrid User Benefits](https://azure.microsoft.com/pricing/hybrid-benefit/faq/) for more details.
enum LicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueWindowsServer("Windows_Server");

  static LicenseType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Windows_Server" => .valueWindowsServer,
    _ => throw ArgumentError('Unknown LicenseType value: $value'),
  };
}
