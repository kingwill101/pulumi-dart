// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The share mount point.
class const MountPointMapResponse({
  /// Mount point for the share.
  required final pulumi.Input<String> mountPoint,

  /// Mounting type.
  required final pulumi.Input<String> mountType,

  /// ID of the role to which share is mounted.
  required final pulumi.Input<String> roleId,

  /// Role type.
  required final pulumi.Input<String> roleType,

  /// ID of the share mounted to the role VM.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPoint': mountPoint,
      'mountType': mountType,
      'roleId': roleId,
      'roleType': roleType,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPoint: pulumi.decodeInput(map['mountPoint'], pulumi.decodeString),
      mountType: pulumi.decodeInput(map['mountType'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
      roleType: pulumi.decodeInput(map['roleType'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
