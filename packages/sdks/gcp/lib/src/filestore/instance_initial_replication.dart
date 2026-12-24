// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_initial_replication_replica.dart';

class const InstanceInitialReplication({
  /// The replication role.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceInitialReplicationReplica>?>? replicas,

  /// The replication role.
  /// Default value is `STANDBY`.
  /// Possible values are: `ROLE_UNSPECIFIED`, `ACTIVE`, `STANDBY`.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceInitialReplicationReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceInitialReplicationReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceInitialReplicationReplica.fromMap,
        ),
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
