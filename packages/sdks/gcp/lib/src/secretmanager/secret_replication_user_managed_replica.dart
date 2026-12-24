// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_replication_user_managed_replica_customer_managed_encryption.dart';

class const SecretReplicationUserManagedReplica({
  /// Customer Managed Encryption for the secret.
  /// Structure is documented below.
  final pulumi.Input<
    SecretReplicationUserManagedReplicaCustomerManagedEncryption?
  >?
  customerManagedEncryption,

  /// The canonical IDs of the location to replicate data. For example: "us-east1".
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReplicationUserManagedReplicaCustomerManagedEncryption,
            Map<String, dynamic>
          >(customerManagedEncryption, (value) => value.toMap()),
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedEncryption'],
        SecretReplicationUserManagedReplicaCustomerManagedEncryption.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
