// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_effective_replication_replica.dart';

class const InstanceEffectiveReplication({
  /// The replication role.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceEffectiveReplicationReplica>?>? replicas,

  /// (Output)
  /// The replication role.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceEffectiveReplicationReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceEffectiveReplicationReplica,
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
          InstanceEffectiveReplicationReplica.fromMap,
        ),
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
