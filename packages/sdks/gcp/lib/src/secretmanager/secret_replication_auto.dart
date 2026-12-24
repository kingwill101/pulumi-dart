// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_replication_auto_customer_managed_encryption.dart';

class const SecretReplicationAuto({
  /// The customer-managed encryption configuration of the Secret.
  /// If no configuration is provided, Google-managed default
  /// encryption is used.
  /// Structure is documented below.
  final pulumi.Input<SecretReplicationAutoCustomerManagedEncryption?>?
  customerManagedEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReplicationAutoCustomerManagedEncryption,
            Map<String, dynamic>
          >(customerManagedEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedEncryption'],
        SecretReplicationAutoCustomerManagedEncryption.fromMap,
      ),
    );
  }
}
