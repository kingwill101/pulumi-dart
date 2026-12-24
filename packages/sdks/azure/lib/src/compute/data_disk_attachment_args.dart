// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_data_disk_attachment_data_disk_attachment_args_doc}
/// The set of arguments for DataDiskAttachment.
/// {@endtemplate}
/// {@macro pulumi_compute_data_disk_attachment_data_disk_attachment_args_doc}
class const DataDiskAttachmentArgs({
  /// Specifies the caching requirements for this Data Disk. Possible values include `None`, `ReadOnly` and `ReadWrite`.
  required final pulumi.Input<String> caching,

  /// The Create Option of the Data Disk, such as `Empty` or `Attach`. Defaults to `Attach`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? createOption,

  /// The Logical Unit Number of the Data Disk, which needs to be unique within the Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<int> lun,

  /// The ID of an existing Managed Disk which should be attached. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managedDiskId,

  /// The ID of the Virtual Machine to which the Data Disk should be attached. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineId,

  /// Specifies if Write Accelerator is enabled on the disk. This can only be enabled on `Premium_LRS` managed disks with no caching and [M-Series VMs](https://docs.microsoft.com/azure/virtual-machines/workloads/sap/how-to-enable-write-accelerator). Defaults to `false`.
  final pulumi.Input<bool?>? writeAcceleratorEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': caching,
      'createOption': ?createOption,
      'lun': lun,
      'managedDiskId': managedDiskId,
      'virtualMachineId': virtualMachineId,
      'writeAcceleratorEnabled': ?writeAcceleratorEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      createOption: pulumi.decodeOptionalInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      managedDiskId: pulumi.decodeInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
      writeAcceleratorEnabled: pulumi.decodeOptionalInput(
        map['writeAcceleratorEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
