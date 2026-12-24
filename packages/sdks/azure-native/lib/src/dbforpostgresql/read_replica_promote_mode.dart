import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of operation to apply on the read replica. This property is write only. Standalone means that the read replica will be promoted to a standalone server, and will become a completely independent entity from the replication set. Switchover means that the read replica will roles with the primary server.
enum ReadReplicaPromoteMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standalone("Standalone"),
  switchover("Switchover");

  static ReadReplicaPromoteMode fromValue(String value) => switch (value) {
    "Standalone" => .standalone,
    "Switchover" => .switchover,
    _ => throw ArgumentError('Unknown ReadReplicaPromoteMode value: $value'),
  };
}
