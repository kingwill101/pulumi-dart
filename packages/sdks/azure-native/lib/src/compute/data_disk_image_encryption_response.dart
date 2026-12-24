// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains encryption settings for a data disk image.
class const DataDiskImageEncryptionResponse({
  /// A relative URI containing the resource ID of the disk encryption set.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// This property specifies the logical unit number of the data disk. This value is used to identify data disks within the Virtual Machine and therefore must be unique for each data disk attached to the Virtual Machine.
  required final pulumi.Input<int> lun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'lun': lun,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
    );
  }
}
