import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI. For performance characteristics of SCSI over NVMe, see Local SSD performance.
enum AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterface(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  nvdimm("NVDIMM"),
  nvme("NVME"),
  scsi("SCSI");

  static AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterface
  fromValue(String value) => switch (value) {
    "NVDIMM" => .nvdimm,
    "NVME" => .nvme,
    "SCSI" => .scsi,
    _ => throw ArgumentError(
      'Unknown AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskInterface value: $value',
    ),
  };
}
