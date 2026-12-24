import 'package:pulumi/pulumi.dart' as pulumi;

/// NIC type
enum NICType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVmxnet3("vmxnet3"),
  valueVmxnet2("vmxnet2"),
  valueVmxnet("vmxnet"),
  valueE1000("e1000"),
  valueE1000e("e1000e"),
  valuePcnet32("pcnet32");

  static NICType fromValue(String value) => switch (value) {
    "vmxnet3" => .valueVmxnet3,
    "vmxnet2" => .valueVmxnet2,
    "vmxnet" => .valueVmxnet,
    "e1000" => .valueE1000,
    "e1000e" => .valueE1000e,
    "pcnet32" => .valuePcnet32,
    _ => throw ArgumentError('Unknown NICType value: $value'),
  };
}
