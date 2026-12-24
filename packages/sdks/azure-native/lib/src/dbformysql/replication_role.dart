import 'package:pulumi/pulumi.dart' as pulumi;

/// The replication role.
enum ReplicationRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSource("Source"),
  valueReplica("Replica");

  static ReplicationRole fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Source" => .valueSource,
    "Replica" => .valueReplica,
    _ => throw ArgumentError('Unknown ReplicationRole value: $value'),
  };
}
