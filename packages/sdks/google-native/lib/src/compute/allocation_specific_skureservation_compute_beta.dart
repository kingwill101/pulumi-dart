// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_specific_skuallocation_reserved_instance_properties_compute_beta.dart';

/// This reservation type allows to pre allocate specific instance configuration. Next ID: 6
class const AllocationSpecificSKUReservationComputeBeta({
  /// Specifies the number of resources that are allocated.
  final pulumi.Input<String?>? count,

  /// The instance properties for the reservation.
  final pulumi.Input<
    AllocationSpecificSKUAllocationReservedInstancePropertiesComputeBeta?
  >?
  instanceProperties,

  /// Specifies the instance template to create the reservation. If you use this field, you must exclude the instanceProperties field. This field is optional, and it can be a full or partial URL. For example, the following are all valid URLs to an instance template: - https://www.googleapis.com/compute/v1/projects/project /global/instanceTemplates/instanceTemplate - projects/project/global/instanceTemplates/instanceTemplate - global/instanceTemplates/instanceTemplate
  final pulumi.Input<String?>? sourceInstanceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'instanceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationSpecificSKUAllocationReservedInstancePropertiesComputeBeta,
            Map<String, dynamic>
          >(instanceProperties, (value) => value.toMap()),
      'sourceInstanceTemplate': ?sourceInstanceTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeString),
      instanceProperties: pulumi.decodeOptionalObjectInput(
        map['instanceProperties'],
        AllocationSpecificSKUAllocationReservedInstancePropertiesComputeBeta
            .fromMap,
      ),
      sourceInstanceTemplate: pulumi.decodeOptionalInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
