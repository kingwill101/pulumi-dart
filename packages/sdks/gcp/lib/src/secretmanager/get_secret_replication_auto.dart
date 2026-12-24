// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_replication_auto_customer_managed_encryption.dart';

class const GetSecretReplicationAuto({
  /// The customer-managed encryption configuration of the Secret.
  /// If no configuration is provided, Google-managed default
  /// encryption is used.
  required final pulumi.Input<
    List<GetSecretReplicationAutoCustomerManagedEncryption>
  >
  customerManagedEncryptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryptions':
          pulumi.Input.mapInputValue<
            List<GetSecretReplicationAutoCustomerManagedEncryption>,
            List<Map<String, dynamic>>
          >(
            customerManagedEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretReplicationAutoCustomerManagedEncryption,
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
          GetSecretReplicationAutoCustomerManagedEncryption.fromMap,
        ),
      ),
    );
  }
}
