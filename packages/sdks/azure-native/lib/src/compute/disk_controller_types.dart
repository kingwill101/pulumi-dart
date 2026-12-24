import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk controller type configured for the VM. **Note:** This property will be set to the default disk controller type if not specified provided virtual machine is being created with 'hyperVGeneration' set to V2 based on the capabilities of the operating system disk and VM size from the the specified minimum api version. You need to deallocate the VM before updating its disk controller type unless you are updating the VM size in the VM configuration which implicitly deallocates and reallocates the VM. Minimum api-version: 2022-08-01.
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
