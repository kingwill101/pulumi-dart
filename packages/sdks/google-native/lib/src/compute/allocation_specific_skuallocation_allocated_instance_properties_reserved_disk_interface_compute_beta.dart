import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI. For performance characteristics of SCSI over NVMe, see Local SSD performance.
enum AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterfaceComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  nvme("NVME"),
  scsi("SCSI");

  static AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterfaceComputeBeta
  fromValue(String value) => switch (value) {
    "NVME" => .nvme,
    "SCSI" => .scsi,
    _ => throw ArgumentError(
      'Unknown AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterfaceComputeBeta value: $value',
    ),
  };
}
