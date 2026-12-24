import 'package:pulumi/pulumi.dart' as pulumi;

/// Replication mode of the link
enum ReplicationModeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAsync("Async"),
  valueSync("Sync");

  static ReplicationModeType fromValue(String value) => switch (value) {
    "Async" => .valueAsync,
    "Sync" => .valueSync,
    _ => throw ArgumentError('Unknown ReplicationModeType value: $value'),
  };
}
