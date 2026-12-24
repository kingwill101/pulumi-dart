// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUser({
  /// GID of the file system user.
  required final pulumi.Input<int> gid,

  /// List of secondary GIDs for the file system user.
  final pulumi.Input<List<int>?>? secondaryGids,

  /// UID of the file system user.
  required final pulumi.Input<int> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gid': gid,
      'secondaryGids': ?secondaryGids,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeInput(map['gid'], pulumi.decodeInt),
      secondaryGids: pulumi.decodeOptionalInput(
        map['secondaryGids'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeInt),
    );
  }
}
