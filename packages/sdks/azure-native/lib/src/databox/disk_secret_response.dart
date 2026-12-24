// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains all the secrets of a Disk.
class const DiskSecretResponse({
  /// Bit Locker key of the disk which can be used to unlock the disk to copy data.
  required final pulumi.Input<String> bitLockerKey,

  /// Serial number of the assigned disk.
  required final pulumi.Input<String> diskSerialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitLockerKey': bitLockerKey,
      'diskSerialNumber': diskSerialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitLockerKey: pulumi.decodeInput(
        map['bitLockerKey'],
        pulumi.decodeString,
      ),
      diskSerialNumber: pulumi.decodeInput(
        map['diskSerialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
