// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultSpaceSettingsCustomPosixUserConfig({
  /// The POSIX group ID.
  required final pulumi.Input<int> gid,

  /// The POSIX user ID.
  required final pulumi.Input<int> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gid': gid, 'uid': uid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeInput(map['gid'], pulumi.decodeInt),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeInt),
    );
  }
}
