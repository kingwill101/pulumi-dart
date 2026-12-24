// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key.dart';

/// Boot disk configurations.
class const BootDiskConfig({
  /// Optional. Customer encryption key for boot disk.
  final pulumi.Input<CustomerEncryptionKey?>? customerEncryptionKey,

  /// Optional. Whether the boot disk will be created with confidential compute mode.
  final pulumi.Input<bool?>? enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKey,
            Map<String, dynamic>
          >(customerEncryptionKey, (value) => value.toMap()),
      'enableConfidentialCompute': ?enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['customerEncryptionKey'],
        CustomerEncryptionKey.fromMap,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
