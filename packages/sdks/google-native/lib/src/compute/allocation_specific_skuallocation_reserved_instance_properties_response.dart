// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response.dart';
import 'allocation_specific_skuallocation_allocated_instance_properties_reserved_disk_response.dart';

/// Properties of the SKU instances being reserved. Next ID: 9
class const AllocationSpecificSKUAllocationReservedInstancePropertiesResponse({
  /// Specifies accelerator type and count.
  required final pulumi.Input<List<AcceleratorConfigResponse>>
  guestAccelerators,

  /// Specifies amount of local ssd to reserve with each instance. The type of disk is local-ssd.
  required final pulumi.Input<
    List<
      AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponse
    >
  >
  localSsds,

  /// An opaque location hint used to place the allocation close to other resources. This field is for use by internal tools that use the public API.
  required final pulumi.Input<String> locationHint,

  /// Specifies type of machine (name only) which has fixed number of vCPUs and fixed amount of memory. This also includes specifying custom machine type following custom-NUMBER_OF_CPUS-AMOUNT_OF_MEMORY pattern.
  required final pulumi.Input<String> machineType,

  /// Specifies the number of hours after reservation creation where instances using the reservation won't be scheduled for maintenance.
  required final pulumi.Input<int> maintenanceFreezeDurationHours,

  /// Specifies the frequency of planned maintenance events. The accepted values are: `PERIODIC`.
  required final pulumi.Input<String> maintenanceInterval,

  /// Minimum cpu platform the reservation.
  required final pulumi.Input<String> minCpuPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponse>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localSsds':
          pulumi.Input.mapInputValue<
            List<
              AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponse
            >,
            List<Map<String, dynamic>>
          >(
            localSsds,
            (value) =>
                pulumi.Input.encodeList<
                  AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locationHint': locationHint,
      'machineType': machineType,
      'maintenanceFreezeDurationHours': maintenanceFreezeDurationHours,
      'maintenanceInterval': maintenanceInterval,
      'minCpuPlatform': minCpuPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) =>
            pulumi.decodeObjectList(value, AcceleratorConfigResponse.fromMap),
      ),
      localSsds: pulumi.decodeInput(
        map['localSsds'],
        (value) => pulumi.decodeObjectList(
          value,
          AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponse
              .fromMap,
        ),
      ),
      locationHint: pulumi.decodeInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      maintenanceFreezeDurationHours: pulumi.decodeInput(
        map['maintenanceFreezeDurationHours'],
        pulumi.decodeInt,
      ),
      maintenanceInterval: pulumi.decodeInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
