// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeBucketWithServerFileSystemNfsUser({
  /// The POSIX group ID used by the bucket when accessing volume data over NFS.
  required final pulumi.Input<int> groupId,

  /// The POSIX user ID used by the bucket when accessing volume data over NFS.
  required final pulumi.Input<int> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId, 'userId': userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeInt),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeInt),
    );
  }
}
