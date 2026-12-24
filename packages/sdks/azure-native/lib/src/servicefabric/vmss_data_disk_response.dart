// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed data disk description.
class const VmssDataDiskResponse({
  /// Managed data disk letter. It can not use the reserved letter C or D and it can not change after created.
  required final pulumi.Input<String> diskLetter,

  /// Disk size for each vm in the node type in GBs.
  required final pulumi.Input<int> diskSizeGB,

  /// Managed data disk type. Specifies the storage account type for the managed disk
  required final pulumi.Input<String> diskType,

  /// Specifies the logical unit number of the data disk. This value is used to identify data disks within the VM and therefore must be unique for each data disk attached to a VM. Lun 0 is reserved for the service fabric data disk.
  required final pulumi.Input<int> lun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskLetter': diskLetter,
      'diskSizeGB': diskSizeGB,
      'diskType': diskType,
      'lun': lun,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskLetter: pulumi.decodeInput(map['diskLetter'], pulumi.decodeString),
      diskSizeGB: pulumi.decodeInput(map['diskSizeGB'], pulumi.decodeInt),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
    );
  }
}
