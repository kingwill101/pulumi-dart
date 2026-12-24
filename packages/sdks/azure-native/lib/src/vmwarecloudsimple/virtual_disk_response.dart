// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual disk model
class const VirtualDiskResponse({
  /// Disk's Controller id
  required final pulumi.Input<String> controllerId,

  /// Disk's independence mode type
  required final pulumi.Input<String> independenceMode,

  /// Disk's total size
  required final pulumi.Input<int> totalSize,

  /// Disk's id
  final pulumi.Input<String?>? virtualDiskId,

  /// Disk's display name
  required final pulumi.Input<String> virtualDiskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controllerId': controllerId,
      'independenceMode': independenceMode,
      'totalSize': totalSize,
      'virtualDiskId': ?virtualDiskId,
      'virtualDiskName': virtualDiskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controllerId: pulumi.decodeInput(
        map['controllerId'],
        pulumi.decodeString,
      ),
      independenceMode: pulumi.decodeInput(
        map['independenceMode'],
        pulumi.decodeString,
      ),
      totalSize: pulumi.decodeInput(map['totalSize'], pulumi.decodeInt),
      virtualDiskId: pulumi.decodeOptionalInput(
        map['virtualDiskId'],
        pulumi.decodeString,
      ),
      virtualDiskName: pulumi.decodeInput(
        map['virtualDiskName'],
        pulumi.decodeString,
      ),
    );
  }
}
