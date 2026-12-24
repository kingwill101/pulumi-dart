// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the billing related details of the AzureLargeStorageInstance.
class const StorageBillingPropertiesResponse({
  /// the billing mode for the storage instance
  final pulumi.Input<String?>? billingMode,

  /// the SKU type that is provisioned
  final pulumi.Input<String?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'billingMode': ?billingMode, 'sku': ?sku};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingMode: pulumi.decodeOptionalInput(
        map['billingMode'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
    );
  }
}
