// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_response_customer_managed_key_encryption.dart';

/// Settings to encrypt a service
class const EncryptionResponse({
  /// The encryption settings for the customer-managed key
  final pulumi.Input<EncryptionResponseCustomerManagedKeyEncryption?>?
  customerManagedKeyEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionResponseCustomerManagedKeyEncryption,
            Map<String, dynamic>
          >(customerManagedKeyEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedKeyEncryption'],
        EncryptionResponseCustomerManagedKeyEncryption.fromMap,
      ),
    );
  }
}
