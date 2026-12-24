import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Vm Security Type
enum AzureVmSecurityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  standard("Standard"),
  tVM("TVM"),
  cVM("CVM");

  static AzureVmSecurityType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Standard" => .standard,
    "TVM" => .tVM,
    "CVM" => .cVM,
    _ => throw ArgumentError('Unknown AzureVmSecurityType value: $value'),
  };
}
