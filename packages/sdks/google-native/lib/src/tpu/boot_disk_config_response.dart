// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key_response.dart';

/// Boot disk configurations.
class const BootDiskConfigResponse({
  /// Optional. Customer encryption key for boot disk.
  required final pulumi.Input<CustomerEncryptionKeyResponse>
  customerEncryptionKey,

  /// Optional. Whether the boot disk will be created with confidential compute mode.
  required final pulumi.Input<bool> enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerEncryptionKey':
          pulumi.Input.mapInputValue<
            CustomerEncryptionKeyResponse,
            Map<String, dynamic>
          >(customerEncryptionKey, (value) => value.toMap()),
      'enableConfidentialCompute': enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerEncryptionKey: pulumi.decodeObjectInput(
        map['customerEncryptionKey'],
        CustomerEncryptionKeyResponse.fromMap,
      ),
      enableConfidentialCompute: pulumi.decodeInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
