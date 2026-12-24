import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server workload type.
enum SqlWorkloadType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gENERAL("GENERAL"),
  oLTP("OLTP"),
  dW("DW");

  static SqlWorkloadType fromValue(String value) => switch (value) {
    "GENERAL" => .gENERAL,
    "OLTP" => .oLTP,
    "DW" => .dW,
    _ => throw ArgumentError('Unknown SqlWorkloadType value: $value'),
  };
}
