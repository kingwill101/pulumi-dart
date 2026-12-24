// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_specific_skuallocation_reserved_instance_properties_compute_beta.dart';

class const FutureReservationSpecificSKUPropertiesComputeBeta({
  /// Properties of the SKU instances being reserved.
  final pulumi.Input<
    AllocationSpecificSKUAllocationReservedInstancePropertiesComputeBeta?
  >?
  instanceProperties,

  /// The instance template that will be used to populate the ReservedInstanceProperties of the future reservation
  final pulumi.Input<String?>? sourceInstanceTemplate,

  /// Total number of instances for which capacity assurance is requested at a future time period.
  final pulumi.Input<String?>? totalCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationSpecificSKUAllocationReservedInstancePropertiesComputeBeta,
            Map<String, dynamic>
          >(instanceProperties, (value) => value.toMap()),
      'sourceInstanceTemplate': ?sourceInstanceTemplate,
      'totalCount': ?totalCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceProperties: pulumi.decodeOptionalObjectInput(
        map['instanceProperties'],
        AllocationSpecificSKUAllocationReservedInstancePropertiesComputeBeta
            .fromMap,
      ),
      sourceInstanceTemplate: pulumi.decodeOptionalInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
      totalCount: pulumi.decodeOptionalInput(
        map['totalCount'],
        pulumi.decodeString,
      ),
    );
  }
}
