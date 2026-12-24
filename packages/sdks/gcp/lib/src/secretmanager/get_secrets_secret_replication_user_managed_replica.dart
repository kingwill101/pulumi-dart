// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret_replication_user_managed_replica_customer_managed_encryption.dart';

class const GetSecretsSecretReplicationUserManagedReplica({
  /// Customer Managed Encryption for the secret.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetSecretsSecretReplicationUserManagedReplicaCustomerManagedEncryption>
  >
  customerManagedEncryptions,

  /// The canonical IDs of the location to replicate data.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryptions':
          pulumi.Input.mapInputValue<
            List<
              GetSecretsSecretReplicationUserManagedReplicaCustomerManagedEncryption
            >,
            List<Map<String, dynamic>>
          >(
            customerManagedEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretsSecretReplicationUserManagedReplicaCustomerManagedEncryption,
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
          GetSecretsSecretReplicationUserManagedReplicaCustomerManagedEncryption
              .fromMap,
        ),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
