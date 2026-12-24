// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The share mount point.
class const MountPointMap({
  /// ID of the share mounted to the role VM.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'shareId': shareId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
