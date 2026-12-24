import 'package:pulumi/pulumi.dart' as pulumi;

/// NIC type
enum NICType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueE1000("E1000"),
  valueE1000E("E1000E"),
  valuePCNET32("PCNET32"),
  valueVMXNET("VMXNET"),
  valueVMXNET2("VMXNET2"),
  valueVMXNET3("VMXNET3");

  static NICType fromValue(String value) => switch (value) {
    "E1000" => .valueE1000,
    "E1000E" => .valueE1000E,
    "PCNET32" => .valuePCNET32,
    "VMXNET" => .valueVMXNET,
    "VMXNET2" => .valueVMXNET2,
    "VMXNET3" => .valueVMXNET3,
    _ => throw ArgumentError('Unknown NICType value: $value'),
  };
}
