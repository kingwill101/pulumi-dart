// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceFromMachineImageScratchDisk({
  /// Name with which the attached disk is accessible under /dev/disk/by-id/
  final pulumi.Input<String?>? deviceName,

  /// The disk interface used for attaching this disk. One of SCSI or NVME.
  required final pulumi.Input<String> interface,

  /// The size of the disk in gigabytes. One of 375 or 3000.
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': ?deviceName,
      'interface': interface,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
