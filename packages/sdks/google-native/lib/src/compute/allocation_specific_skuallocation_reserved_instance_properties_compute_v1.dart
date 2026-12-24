// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_compute_v1.dart';
import 'allocation_specific_skuallocation_allocated_instance_properties_reserved_disk_compute_v1.dart';

/// Properties of the SKU instances being reserved. Next ID: 9
class const AllocationSpecificSKUAllocationReservedInstancePropertiesComputeV1({
  /// Specifies accelerator type and count.
  final pulumi.Input<List<AcceleratorConfigComputeV1>?>? guestAccelerators,

  /// Specifies amount of local ssd to reserve with each instance. The type of disk is local-ssd.
  final pulumi.Input<
    List<
      AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskComputeV1
    >?
  >?
  localSsds,

  /// An opaque location hint used to place the allocation close to other resources. This field is for use by internal tools that use the public API.
  final pulumi.Input<String?>? locationHint,

  /// Specifies type of machine (name only) which has fixed number of vCPUs and fixed amount of memory. This also includes specifying custom machine type following custom-NUMBER_OF_CPUS-AMOUNT_OF_MEMORY pattern.
  final pulumi.Input<String?>? machineType,

  /// Minimum cpu platform the reservation.
  final pulumi.Input<String?>? minCpuPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestAccelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcceleratorConfigComputeV1>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localSsds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            localSsds,
            (value) =>
                pulumi.Input.encodeList<
                  AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locationHint': ?locationHint,
      'machineType': ?machineType,
      'minCpuPlatform': ?minCpuPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestAccelerators: pulumi.decodeOptionalInput(
        map['guestAccelerators'],
        (value) =>
            pulumi.decodeObjectList(value, AcceleratorConfigComputeV1.fromMap),
      ),
      localSsds: pulumi.decodeOptionalInput(
        map['localSsds'],
        (value) => pulumi.decodeObjectList(
          value,
          AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskComputeV1
              .fromMap,
        ),
      ),
      locationHint: pulumi.decodeOptionalInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
