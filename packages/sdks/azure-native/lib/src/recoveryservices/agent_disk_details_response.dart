// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent disk details.
class const AgentDiskDetailsResponse({
  /// The disk capacity in bytes.
  required final pulumi.Input<double> capacityInBytes,

  /// The disk Id.
  required final pulumi.Input<String> diskId,

  /// The disk name.
  required final pulumi.Input<String> diskName,

  /// A value indicating whether the disk is the OS disk.
  required final pulumi.Input<String> isOSDisk,

  /// The lun of disk.
  required final pulumi.Input<int> lunId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': capacityInBytes,
      'diskId': diskId,
      'diskName': diskName,
      'isOSDisk': isOSDisk,
      'lunId': lunId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      isOSDisk: pulumi.decodeInput(map['isOSDisk'], pulumi.decodeString),
      lunId: pulumi.decodeInput(map['lunId'], pulumi.decodeInt),
    );
  }
}
