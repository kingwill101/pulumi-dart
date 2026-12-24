// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_billing_properties.dart';

/// described the storage properties of the azure large storage instance
class const StorageProperties({
  /// the kind of storage instance
  final pulumi.Input<String?>? generation,

  /// the hardware type of the storage instance
  final pulumi.Input<dynamic>? hardwareType,

  /// the offering type for which the resource is getting provisioned
  final pulumi.Input<String?>? offeringType,

  /// the billing related information for the resource
  final pulumi.Input<StorageBillingProperties?>? storageBillingProperties,

  /// the storage protocol for which the resource is getting provisioned
  final pulumi.Input<String?>? storageType,

  /// the workload for which the resource is getting provisioned
  final pulumi.Input<String?>? workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generation': ?generation,
      'hardwareType': ?hardwareType,
      'offeringType': ?offeringType,
      'storageBillingProperties':
          ?pulumi.Input.mapOptionalInputValue<
            StorageBillingProperties,
            Map<String, dynamic>
          >(storageBillingProperties, (value) => value.toMap()),
      'storageType': ?storageType,
      'workloadType': ?workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      hardwareType: pulumi.decodeOptionalInput(
        map['hardwareType'],
        (value) => value,
      ),
      offeringType: pulumi.decodeOptionalInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      storageBillingProperties: pulumi.decodeOptionalObjectInput(
        map['storageBillingProperties'],
        StorageBillingProperties.fromMap,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      workloadType: pulumi.decodeOptionalInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
