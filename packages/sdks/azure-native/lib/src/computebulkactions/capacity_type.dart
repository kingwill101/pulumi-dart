import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies capacity type for launching instances. It can be in terms of VMs or vCPUs.
enum CapacityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vM("VM"),
  vCpu("VCpu");

  static CapacityType fromValue(String value) => switch (value) {
    "VM" => .vM,
    "VCpu" => .vCpu,
    _ => throw ArgumentError('Unknown CapacityType value: $value'),
  };
}
