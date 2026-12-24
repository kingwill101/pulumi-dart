// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_encryption_response.dart';

/// Represents a Replica for this Secret.
class const ReplicaResponse({
  /// Optional. The customer-managed encryption configuration of the User-Managed Replica. If no configuration is provided, Google-managed default encryption is used. Updates to the Secret encryption configuration only apply to SecretVersions added afterwards. They do not apply retroactively to existing SecretVersions.
  required final pulumi.Input<CustomerManagedEncryptionResponse>
  customerManagedEncryption,

  /// The canonical IDs of the location to replicate data. For example: `"us-east1"`.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryption':
          pulumi.Input.mapInputValue<
            CustomerManagedEncryptionResponse,
            Map<String, dynamic>
          >(customerManagedEncryption, (value) => value.toMap()),
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryption: pulumi.decodeObjectInput(
        map['customerManagedEncryption'],
        CustomerManagedEncryptionResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
