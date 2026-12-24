// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the billing related details of the AzureBareMetalStorageInstance.
class const StorageBillingPropertiesResponse({
  /// the SKU type that is provisioned
  final pulumi.Input<String?>? azureBareMetalStorageInstanceSize,

  /// the billing mode for the storage instance
  final pulumi.Input<String?>? billingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBareMetalStorageInstanceSize': ?azureBareMetalStorageInstanceSize,
      'billingMode': ?billingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBareMetalStorageInstanceSize: pulumi.decodeOptionalInput(
        map['azureBareMetalStorageInstanceSize'],
        pulumi.decodeString,
      ),
      billingMode: pulumi.decodeOptionalInput(
        map['billingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
