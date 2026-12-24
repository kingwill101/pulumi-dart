// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_replication_user_managed_replica.dart';

class const GetSecretReplicationUserManaged({
  /// The list of Replicas for this Secret. Cannot be empty.
  required final pulumi.Input<List<GetSecretReplicationUserManagedReplica>>
  replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<
            List<GetSecretReplicationUserManagedReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretReplicationUserManagedReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretReplicationUserManagedReplica.fromMap,
        ),
      ),
    );
  }
}
