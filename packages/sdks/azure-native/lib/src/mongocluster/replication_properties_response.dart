// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica properties of the mongo cluster.
class const ReplicationPropertiesResponse({
  /// The replication link state of the replica cluster.
  required final pulumi.Input<String> replicationState,

  /// The replication role of the cluster
  required final pulumi.Input<String> role,

  /// The resource id the source cluster for the replica cluster.
  required final pulumi.Input<String> sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicationState': replicationState,
      'role': role,
      'sourceResourceId': sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicationState: pulumi.decodeInput(
        map['replicationState'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
