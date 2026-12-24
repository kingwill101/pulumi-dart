// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BitLocker recovery key or password to the specified drive
class const DriveBitLockerKeyResponse({
  /// BitLocker recovery key or password
  final pulumi.Input<String?>? bitLockerKey,

  /// Drive ID
  final pulumi.Input<String?>? driveId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitLockerKey': ?bitLockerKey,
      'driveId': ?driveId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitLockerKey: pulumi.decodeOptionalInput(
        map['bitLockerKey'],
        pulumi.decodeString,
      ),
      driveId: pulumi.decodeOptionalInput(map['driveId'], pulumi.decodeString),
    );
  }
}
