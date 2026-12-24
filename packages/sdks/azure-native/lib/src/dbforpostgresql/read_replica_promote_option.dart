import 'package:pulumi/pulumi.dart' as pulumi;

/// Data synchronization option to use when processing the operation specified in the promoteMode property. This property is write only.
enum ReadReplicaPromoteOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  planned("Planned"),
  forced("Forced");

  static ReadReplicaPromoteOption fromValue(String value) => switch (value) {
    "Planned" => .planned,
    "Forced" => .forced,
    _ => throw ArgumentError('Unknown ReadReplicaPromoteOption value: $value'),
  };
}
