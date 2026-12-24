import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. For most machine types, the default is SCSI. Local SSDs can use either NVME or SCSI. In certain configurations, persistent disks can use NVMe. For more information, see About persistent disks.
enum AttachedDiskInterface(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nvdimm("NVDIMM"),
  nvme("NVME"),
  scsi("SCSI");

  static AttachedDiskInterface fromValue(String value) => switch (value) {
    "NVDIMM" => .nvdimm,
    "NVME" => .nvme,
    "SCSI" => .scsi,
    _ => throw ArgumentError('Unknown AttachedDiskInterface value: $value'),
  };
}
