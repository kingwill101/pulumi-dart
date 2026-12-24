// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret_replication_auto_customer_managed_encryption.dart';

class const GetSecretsSecretReplicationAuto({
  /// Customer Managed Encryption for the secret.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetSecretsSecretReplicationAutoCustomerManagedEncryption>
  >
  customerManagedEncryptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryptions':
          pulumi.Input.mapInputValue<
            List<GetSecretsSecretReplicationAutoCustomerManagedEncryption>,
            List<Map<String, dynamic>>
          >(
            customerManagedEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretsSecretReplicationAutoCustomerManagedEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryptions: pulumi.decodeInput(
        map['customerManagedEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretsSecretReplicationAutoCustomerManagedEncryption.fromMap,
        ),
      ),
    );
  }
}
