// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_compute_v1.dart';
import 'allocation_specific_skuallocation_allocated_instance_properties_reserved_disk_response_compute_v1.dart';

/// Properties of the SKU instances being reserved. Next ID: 9
class const AllocationSpecificSKUAllocationReservedInstancePropertiesResponseComputeV1({
  /// Specifies accelerator type and count.
  required final pulumi.Input<List<AcceleratorConfigResponseComputeV1>>
  guestAccelerators,

  /// Specifies amount of local ssd to reserve with each instance. The type of disk is local-ssd.
  required final pulumi.Input<
    List<
      AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponseComputeV1
    >
  >
  localSsds,

  /// An opaque location hint used to place the allocation close to other resources. This field is for use by internal tools that use the public API.
  required final pulumi.Input<String> locationHint,

  /// Specifies type of machine (name only) which has fixed number of vCPUs and fixed amount of memory. This also includes specifying custom machine type following custom-NUMBER_OF_CPUS-AMOUNT_OF_MEMORY pattern.
  required final pulumi.Input<String> machineType,

  /// Minimum cpu platform the reservation.
  required final pulumi.Input<String> minCpuPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localSsds':
          pulumi.Input.mapInputValue<
            List<
              AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            localSsds,
            (value) =>
                pulumi.Input.encodeList<
                  AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locationHint': locationHint,
      'machineType': machineType,
      'minCpuPlatform': minCpuPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          AcceleratorConfigResponseComputeV1.fromMap,
        ),
      ),
      localSsds: pulumi.decodeInput(
        map['localSsds'],
        (value) => pulumi.decodeObjectList(
          value,
          AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponseComputeV1
              .fromMap,
        ),
      ),
      locationHint: pulumi.decodeInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
