import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPostgresqlDatabaseStatusReplica({
  /// Whether the member is healthy.
  required final pulumi.Input<bool> healthy,

  /// The member index. Read `role` for which member accepts writes: a failover moves the primary without renumbering.
  required final pulumi.Input<int> index,

  /// Replication lag in seconds. 0 for the primary, and for a streaming member whose engine printed no numeric lag.
  required final pulumi.Input<double> lagSeconds,

  /// Whether the member is streaming from the primary. False for a primary, which has no stream to report, and for an unhealthy member, which is not probed.
  required final pulumi.Input<bool> replicating,

  /// `primary`, `replica`, or `unknown` while a transition is moving the topology.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthy': healthy,
      'index': index,
      'lagSeconds': lagSeconds,
      'replicating': replicating,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthy: pulumi.decodeInput(map['healthy'], pulumi.decodeBool),
      index: pulumi.decodeInput(map['index'], pulumi.decodeInt),
      lagSeconds: pulumi.decodeInput(map['lagSeconds'], pulumi.decodeNumber),
      replicating: pulumi.decodeInput(map['replicating'], pulumi.decodeBool),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
