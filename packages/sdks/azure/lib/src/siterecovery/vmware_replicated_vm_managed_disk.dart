// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareReplicatedVmManagedDisk({
  /// The ID of the disk to be replicated.
  required final pulumi.Input<String> diskId,

  /// The ID of the storage account that should be used for logging during replication.
  final pulumi.Input<String?>? logStorageAccountId,

  /// The ID of the Disk Encryption Set that should be used for the disks when a failover is done.
  final pulumi.Input<String?>? targetDiskEncryptionSetId,

  /// The disk type of the disk to be created when a failover is done. Possible values are `Premium_LRS`, `PremiumV2_LRS`, `Premium_ZRS`, `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS` and `UltraSSD_LRS`.
  required final pulumi.Input<String> targetDiskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': diskId,
      'logStorageAccountId': ?logStorageAccountId,
      'targetDiskEncryptionSetId': ?targetDiskEncryptionSetId,
      'targetDiskType': targetDiskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      logStorageAccountId: pulumi.decodeOptionalInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      targetDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['targetDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      targetDiskType: pulumi.decodeInput(
        map['targetDiskType'],
        pulumi.decodeString,
      ),
    );
  }
}
