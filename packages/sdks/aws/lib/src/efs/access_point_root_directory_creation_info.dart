// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessPointRootDirectoryCreationInfo({
  /// POSIX group ID to apply to the `rootDirectory`.
  required final pulumi.Input<int> ownerGid,

  /// POSIX user ID to apply to the `rootDirectory`.
  required final pulumi.Input<int> ownerUid,

  /// POSIX permissions to apply to the RootDirectory, in the format of an octal number representing the file's mode bits.
  required final pulumi.Input<String> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ownerGid': ownerGid,
      'ownerUid': ownerUid,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ownerGid: pulumi.decodeInput(map['ownerGid'], pulumi.decodeInt),
      ownerUid: pulumi.decodeInput(map['ownerUid'], pulumi.decodeInt),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
    );
  }
}
