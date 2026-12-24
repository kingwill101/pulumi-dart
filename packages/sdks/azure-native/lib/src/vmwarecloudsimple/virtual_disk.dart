// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_independence_mode.dart';

/// Virtual disk model
class const VirtualDisk({
  /// Disk's Controller id
  required final pulumi.Input<String> controllerId,

  /// Disk's independence mode type
  required final pulumi.Input<DiskIndependenceMode> independenceMode,

  /// Disk's total size
  required final pulumi.Input<int> totalSize,

  /// Disk's id
  final pulumi.Input<String?>? virtualDiskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controllerId': controllerId,
      'independenceMode':
          pulumi.Input.mapInputValue<DiskIndependenceMode, String>(
            independenceMode,
            (value) => value.wireValue,
          ),
      'totalSize': totalSize,
      'virtualDiskId': ?virtualDiskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controllerId: pulumi.decodeInput(
        map['controllerId'],
        pulumi.decodeString,
      ),
      independenceMode: pulumi.decodeEnumInput(
        map['independenceMode'],
        DiskIndependenceMode.fromValue,
      ),
      totalSize: pulumi.decodeInput(map['totalSize'], pulumi.decodeInt),
      virtualDiskId: pulumi.decodeOptionalInput(
        map['virtualDiskId'],
        pulumi.decodeString,
      ),
    );
  }
}
