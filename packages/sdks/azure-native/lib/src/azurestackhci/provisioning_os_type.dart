import 'package:pulumi/pulumi.dart' as pulumi;

/// Target operating system to support polymorphic resource.
enum ProvisioningOsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureLinux("AzureLinux"),
  hCI("HCI");

  static ProvisioningOsType fromValue(String value) => switch (value) {
    "AzureLinux" => .azureLinux,
    "HCI" => .hCI,
    _ => throw ArgumentError('Unknown ProvisioningOsType value: $value'),
  };
}
