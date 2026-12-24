// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_encryption.dart';

/// A replication policy that replicates the Secret payload without any restrictions.
class const Automatic({
  /// Optional. The customer-managed encryption configuration of the Secret. If no configuration is provided, Google-managed default encryption is used. Updates to the Secret encryption configuration only apply to SecretVersions added afterwards. They do not apply retroactively to existing SecretVersions.
  final pulumi.Input<CustomerManagedEncryption?>? customerManagedEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerManagedEncryption,
            Map<String, dynamic>
          >(customerManagedEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedEncryption'],
        CustomerManagedEncryption.fromMap,
      ),
    );
  }
}
