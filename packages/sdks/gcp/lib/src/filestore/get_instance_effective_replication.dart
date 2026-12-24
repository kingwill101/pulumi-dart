// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_effective_replication_replica.dart';

class const GetInstanceEffectiveReplication({
  /// The replication role.
  required final pulumi.Input<List<GetInstanceEffectiveReplicationReplica>>
  replicas,

  /// The replication role.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<
            List<GetInstanceEffectiveReplicationReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceEffectiveReplicationReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceEffectiveReplicationReplica.fromMap,
        ),
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
