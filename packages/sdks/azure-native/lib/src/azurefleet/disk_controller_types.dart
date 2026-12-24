import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk controller type configured for the virtual machines in the scale set. Minimum api-version: 2022-08-01
enum DiskControllerTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sCSI("SCSI"),
  nVMe("NVMe");

  static DiskControllerTypes fromValue(String value) => switch (value) {
    "SCSI" => .sCSI,
    "NVMe" => .nVMe,
    _ => throw ArgumentError('Unknown DiskControllerTypes value: $value'),
  };
}
