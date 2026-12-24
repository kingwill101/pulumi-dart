import 'package:pulumi/pulumi.dart' as pulumi;

/// Role of the server in a replication set.
enum ReplicationRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  primary("Primary"),
  asyncReplica("AsyncReplica"),
  geoAsyncReplica("GeoAsyncReplica");

  static ReplicationRole fromValue(String value) => switch (value) {
    "None" => .none,
    "Primary" => .primary,
    "AsyncReplica" => .asyncReplica,
    "GeoAsyncReplica" => .geoAsyncReplica,
    _ => throw ArgumentError('Unknown ReplicationRole value: $value'),
  };
}
