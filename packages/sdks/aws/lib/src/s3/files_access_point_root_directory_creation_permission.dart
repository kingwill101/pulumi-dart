// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilesAccessPointRootDirectoryCreationPermission({
  /// Owner group ID. Changing this value forces replacement.
  required final pulumi.Input<int> ownerGid,

  /// Owner user ID. Changing this value forces replacement.
  required final pulumi.Input<int> ownerUid,

  /// POSIX permissions in octal notation. Changing this value forces replacement.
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
