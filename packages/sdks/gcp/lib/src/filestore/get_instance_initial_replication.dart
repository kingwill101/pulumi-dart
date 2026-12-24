// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_initial_replication_replica.dart';

class const GetInstanceInitialReplication({
  /// The replication role.
  required final pulumi.Input<List<GetInstanceInitialReplicationReplica>>
  replicas,

  /// The replication role. Default value: "STANDBY" Possible values: ["ROLE_UNSPECIFIED", "ACTIVE", "STANDBY"]
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<
            List<GetInstanceInitialReplicationReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceInitialReplicationReplica,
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
          GetInstanceInitialReplicationReplica.fromMap,
        ),
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
