// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The effective NFS User ID and Group ID when accessing the volume data.
class const NfsUserResponse({
  /// The NFS user's GID
  final pulumi.Input<double?>? groupId,

  /// The NFS user's UID
  final pulumi.Input<double?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': ?groupId, 'userId': ?userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeNumber),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeNumber),
    );
  }
}
