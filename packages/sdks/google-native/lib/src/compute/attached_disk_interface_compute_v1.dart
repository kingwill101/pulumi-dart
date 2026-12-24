import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. For most machine types, the default is SCSI. Local SSDs can use either NVME or SCSI. In certain configurations, persistent disks can use NVMe. For more information, see About persistent disks.
enum AttachedDiskInterfaceComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nvme("NVME"),
  scsi("SCSI");

  static AttachedDiskInterfaceComputeV1 fromValue(String value) =>
      switch (value) {
        "NVME" => .nvme,
        "SCSI" => .scsi,
        _ => throw ArgumentError(
          'Unknown AttachedDiskInterfaceComputeV1 value: $value',
        ),
      };
}
