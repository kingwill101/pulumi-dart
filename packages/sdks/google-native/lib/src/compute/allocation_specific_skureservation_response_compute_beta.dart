// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_specific_skuallocation_reserved_instance_properties_response_compute_beta.dart';

/// This reservation type allows to pre allocate specific instance configuration. Next ID: 6
class const AllocationSpecificSKUReservationResponseComputeBeta({
  /// Indicates how many instances are actually usable currently.
  required final pulumi.Input<String> assuredCount,

  /// Specifies the number of resources that are allocated.
  required final pulumi.Input<String> count,

  /// Indicates how many instances are in use.
  required final pulumi.Input<String> inUseCount,

  /// The instance properties for the reservation.
  required final pulumi.Input<
    AllocationSpecificSKUAllocationReservedInstancePropertiesResponseComputeBeta
  >
  instanceProperties,

  /// Specifies the instance template to create the reservation. If you use this field, you must exclude the instanceProperties field. This field is optional, and it can be a full or partial URL. For example, the following are all valid URLs to an instance template: - https://www.googleapis.com/compute/v1/projects/project /global/instanceTemplates/instanceTemplate - projects/project/global/instanceTemplates/instanceTemplate - global/instanceTemplates/instanceTemplate
  required final pulumi.Input<String> sourceInstanceTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assuredCount': assuredCount,
      'count': count,
      'inUseCount': inUseCount,
      'instanceProperties':
          pulumi.Input.mapInputValue<
            AllocationSpecificSKUAllocationReservedInstancePropertiesResponseComputeBeta,
            Map<String, dynamic>
          >(instanceProperties, (value) => value.toMap()),
      'sourceInstanceTemplate': sourceInstanceTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assuredCount: pulumi.decodeInput(
        map['assuredCount'],
        pulumi.decodeString,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      inUseCount: pulumi.decodeInput(map['inUseCount'], pulumi.decodeString),
      instanceProperties: pulumi.decodeObjectInput(
        map['instanceProperties'],
        AllocationSpecificSKUAllocationReservedInstancePropertiesResponseComputeBeta
            .fromMap,
      ),
      sourceInstanceTemplate: pulumi.decodeInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
