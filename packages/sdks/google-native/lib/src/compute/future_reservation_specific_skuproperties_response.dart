// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_specific_skuallocation_reserved_instance_properties_response.dart';

class const FutureReservationSpecificSKUPropertiesResponse({
  /// Properties of the SKU instances being reserved.
  required final pulumi.Input<
    AllocationSpecificSKUAllocationReservedInstancePropertiesResponse
  >
  instanceProperties,

  /// The instance template that will be used to populate the ReservedInstanceProperties of the future reservation
  required final pulumi.Input<String> sourceInstanceTemplate,

  /// Total number of instances for which capacity assurance is requested at a future time period.
  required final pulumi.Input<String> totalCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceProperties':
          pulumi.Input.mapInputValue<
            AllocationSpecificSKUAllocationReservedInstancePropertiesResponse,
            Map<String, dynamic>
          >(instanceProperties, (value) => value.toMap()),
      'sourceInstanceTemplate': sourceInstanceTemplate,
      'totalCount': totalCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceProperties: pulumi.decodeObjectInput(
        map['instanceProperties'],
        AllocationSpecificSKUAllocationReservedInstancePropertiesResponse
            .fromMap,
      ),
      sourceInstanceTemplate: pulumi.decodeInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
      totalCount: pulumi.decodeInput(map['totalCount'], pulumi.decodeString),
    );
  }
}
