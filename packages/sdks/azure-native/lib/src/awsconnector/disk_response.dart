// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Disk
class const DiskResponse({
  /// Instance attached to the disk.
  final pulumi.Input<String?>? attachedTo,

  /// Attachment state of the disk.
  final pulumi.Input<String?>? attachmentState,

  /// The names to use for your new Lightsail disk.
  final pulumi.Input<String?>? diskName,

  /// IOPS of disk.
  final pulumi.Input<int?>? iops,

  /// Is the Attached disk is the system disk of the Instance.
  final pulumi.Input<bool?>? isSystemDisk,

  /// Path of the disk attached to the instance.
  final pulumi.Input<String?>? path,

  /// Size of the disk attached to the Instance.
  final pulumi.Input<String?>? sizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedTo': ?attachedTo,
      'attachmentState': ?attachmentState,
      'diskName': ?diskName,
      'iops': ?iops,
      'isSystemDisk': ?isSystemDisk,
      'path': ?path,
      'sizeInGb': ?sizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedTo: pulumi.decodeOptionalInput(
        map['attachedTo'],
        pulumi.decodeString,
      ),
      attachmentState: pulumi.decodeOptionalInput(
        map['attachmentState'],
        pulumi.decodeString,
      ),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      isSystemDisk: pulumi.decodeOptionalInput(
        map['isSystemDisk'],
        pulumi.decodeBool,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      sizeInGb: pulumi.decodeOptionalInput(
        map['sizeInGb'],
        pulumi.decodeString,
      ),
    );
  }
}
