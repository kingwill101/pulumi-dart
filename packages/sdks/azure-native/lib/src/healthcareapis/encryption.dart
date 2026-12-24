// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_customer_managed_key_encryption.dart';

/// Settings to encrypt a service
class const Encryption({
  /// The encryption settings for the customer-managed key
  final pulumi.Input<EncryptionCustomerManagedKeyEncryption?>?
  customerManagedKeyEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionCustomerManagedKeyEncryption,
            Map<String, dynamic>
          >(customerManagedKeyEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedKeyEncryption'],
        EncryptionCustomerManagedKeyEncryption.fromMap,
      ),
    );
  }
}
