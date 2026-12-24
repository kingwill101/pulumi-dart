// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_key_encryption.dart';

class const Encryption({
  /// All Customer-managed key encryption properties for the resource.
  final pulumi.Input<CustomerManagedKeyEncryption?>?
  customerManagedKeyEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerManagedKeyEncryption,
            Map<String, dynamic>
          >(customerManagedKeyEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedKeyEncryption'],
        CustomerManagedKeyEncryption.fromMap,
      ),
    );
  }
}
