// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_replication_user_managed_replica_customer_managed_encryption.dart';

class const GetSecretReplicationUserManagedReplica({
  /// Customer Managed Encryption for the secret.
  required final pulumi.Input<
    List<GetSecretReplicationUserManagedReplicaCustomerManagedEncryption>
  >
  customerManagedEncryptions,

  /// The canonical IDs of the location to replicate data. For example: "us-east1".
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryptions':
          pulumi.Input.mapInputValue<
            List<
              GetSecretReplicationUserManagedReplicaCustomerManagedEncryption
            >,
            List<Map<String, dynamic>>
          >(
            customerManagedEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretReplicationUserManagedReplicaCustomerManagedEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryptions: pulumi.decodeInput(
        map['customerManagedEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretReplicationUserManagedReplicaCustomerManagedEncryption
              .fromMap,
        ),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
