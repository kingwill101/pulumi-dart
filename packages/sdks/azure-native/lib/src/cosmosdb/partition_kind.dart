import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the kind of algorithm used for partitioning. For MultiHash, multiple partition keys (upto three maximum) are supported for container create
enum PartitionKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHash("Hash"),
  valueRange("Range"),
  valueMultiHash("MultiHash");

  static PartitionKind fromValue(String value) => switch (value) {
    "Hash" => .valueHash,
    "Range" => .valueRange,
    "MultiHash" => .valueMultiHash,
    _ => throw ArgumentError('Unknown PartitionKind value: $value'),
  };
}
