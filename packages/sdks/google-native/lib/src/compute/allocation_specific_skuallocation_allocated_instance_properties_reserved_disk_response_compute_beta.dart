// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AllocationSpecificSKUAllocationAllocatedInstancePropertiesReservedDiskResponseComputeBeta({
  /// Specifies the size of the disk in base-2 GB.
  required final pulumi.Input<String> diskSizeGb,

  /// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI. For performance characteristics of SCSI over NVMe, see Local SSD performance.
  required final pulumi.Input<String> interface,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskSizeGb': diskSizeGb, 'interface': interface};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
    );
  }
}
