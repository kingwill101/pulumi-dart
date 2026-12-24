import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage workload type.
enum StorageWorkloadType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gENERAL("GENERAL"),
  oLTP("OLTP"),
  dW("DW");

  static StorageWorkloadType fromValue(String value) => switch (value) {
    "GENERAL" => .gENERAL,
    "OLTP" => .oLTP,
    "DW" => .dW,
    _ => throw ArgumentError('Unknown StorageWorkloadType value: $value'),
  };
}
