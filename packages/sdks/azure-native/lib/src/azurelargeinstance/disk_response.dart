// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk information fo the Azure Large Instance
class const DiskResponse({
  /// Specifies the size of an empty data disk in gigabytes.
  final pulumi.Input<int?>? diskSizeGB,

  /// Specifies the logical unit number of the data disk. This value is used to
  /// identify data disks within the VM and therefore must be unique for each data
  /// disk attached to a VM.
  required final pulumi.Input<int> lun,

  /// The disk name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGB': ?diskSizeGB,
      'lun': lun,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
