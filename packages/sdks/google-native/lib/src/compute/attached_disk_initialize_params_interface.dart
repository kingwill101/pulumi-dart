import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI.
enum AttachedDiskInitializeParamsInterface(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nvme("NVME"),
  scsi("SCSI"),
  unspecified("UNSPECIFIED");

  static AttachedDiskInitializeParamsInterface fromValue(String value) =>
      switch (value) {
        "NVME" => .nvme,
        "SCSI" => .scsi,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown AttachedDiskInitializeParamsInterface value: $value',
        ),
      };
}
