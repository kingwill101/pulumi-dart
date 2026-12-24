// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_specific_skuallocation_allocated_instance_properties_reserved_disk_interface_compute_beta.dart';

class const AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskComputeBeta({
  /// Specifies the size of the disk in base-2 GB.
  final pulumi.Input<String?>? diskSizeGb,

  /// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI. For performance characteristics of SCSI over NVMe, see Local SSD performance.
  final pulumi.Input<
    AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterfaceComputeBeta?
  >?
  interface,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGb': ?diskSizeGb,
      'interface':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterfaceComputeBeta,
            String
          >(interface, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeString,
      ),
      interface: pulumi.decodeEnumOptionalInput(
        map['interface'],
        AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterfaceComputeBeta
            .fromValue,
      ),
    );
  }
}
