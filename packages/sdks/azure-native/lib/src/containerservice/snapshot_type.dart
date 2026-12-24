import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of a snapshot. The default is NodePool.
enum SnapshotType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNodePool("NodePool");

  static SnapshotType fromValue(String value) => switch (value) {
    "NodePool" => .valueNodePool,
    _ => throw ArgumentError('Unknown SnapshotType value: $value'),
  };
}
