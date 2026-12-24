// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replica_response_secretmanager_v1beta1.dart';

/// A replication policy that replicates the Secret payload into the locations specified in Secret.replication.user_managed.replicas
class const UserManagedResponseSecretmanagerV1beta1({
  /// The list of Replicas for this Secret. Cannot be empty.
  required final pulumi.Input<List<ReplicaResponseSecretmanagerV1beta1>>
  replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<
            List<ReplicaResponseSecretmanagerV1beta1>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicaResponseSecretmanagerV1beta1,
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
          ReplicaResponseSecretmanagerV1beta1.fromMap,
        ),
      ),
    );
  }
}
