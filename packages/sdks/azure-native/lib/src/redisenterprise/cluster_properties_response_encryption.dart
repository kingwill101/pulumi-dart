// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_properties_response_customer_managed_key_encryption.dart';

/// Encryption-at-rest configuration for the cluster.
class const ClusterPropertiesResponseEncryption({
  /// All Customer-managed key encryption properties for the resource. Set this to an empty object to use Microsoft-managed key encryption.
  final pulumi.Input<ClusterPropertiesResponseCustomerManagedKeyEncryption?>?
  customerManagedKeyEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterPropertiesResponseCustomerManagedKeyEncryption,
            Map<String, dynamic>
          >(customerManagedKeyEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyEncryption: pulumi.decodeOptionalObjectInput(
        map['customerManagedKeyEncryption'],
        ClusterPropertiesResponseCustomerManagedKeyEncryption.fromMap,
      ),
    );
  }
}
