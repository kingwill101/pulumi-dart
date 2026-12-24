// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_customer_managed_key_encryption.dart';

/// All encryption configuration for a resource.
class const Encryption({
  /// All Customer-managed key encryption properties for the resource.
  final pulumi.Input<EncryptionCustomerManagedKeyEncryption?>?
  customerManagedKeyEncryption,

  /// (Optional) Discouraged to include in resource definition. Only needed where it is possible to disable platform (AKA infrastructure) encryption. Azure SQL TDE is an example of this. Values are enabled and disabled.
  final pulumi.Input<dynamic>? infrastructureEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionCustomerManagedKeyEncryption,
            Map<String, dynamic>
          >(customerManagedKeyEncryption, (value) => value.toMap()),
      'infrastructureEncryption': ?infrastructureEncryption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedKeyEncryption'],
        EncryptionCustomerManagedKeyEncryption.fromMap,
      ),
      infrastructureEncryption: pulumi.decodeOptionalInput(
        map['infrastructureEncryption'],
        (value) => value,
      ),
    );
  }
}
