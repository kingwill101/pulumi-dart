// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_replication_user_managed_replica.dart';

class const SecretReplicationUserManaged({
  /// The list of Replicas for this Secret. Cannot be empty.
  /// Structure is documented below.
  required final pulumi.Input<List<SecretReplicationUserManagedReplica>>
  replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<
            List<SecretReplicationUserManagedReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  SecretReplicationUserManagedReplica,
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
          SecretReplicationUserManagedReplica.fromMap,
        ),
      ),
    );
  }
}
