import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the machine group
enum MachineGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("unknown"),
  valueAzureCs("azure-cs"),
  valueAzureSf("azure-sf"),
  valueAzureVmss("azure-vmss"),
  valueUserStatic("user-static");

  static MachineGroupType fromValue(String value) => switch (value) {
    "unknown" => .valueUnknown,
    "azure-cs" => .valueAzureCs,
    "azure-sf" => .valueAzureSf,
    "azure-vmss" => .valueAzureVmss,
    "user-static" => .valueUserStatic,
    _ => throw ArgumentError('Unknown MachineGroupType value: $value'),
  };
}
