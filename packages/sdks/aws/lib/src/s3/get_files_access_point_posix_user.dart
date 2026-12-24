// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFilesAccessPointPosixUser({
  /// POSIX group ID.
  required final pulumi.Input<int> gid,

  /// Set of secondary POSIX group IDs.
  required final pulumi.Input<List<int>> secondaryGids,

  /// POSIX user ID.
  required final pulumi.Input<int> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gid': gid,
      'secondaryGids': secondaryGids,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeInput(map['gid'], pulumi.decodeInt),
      secondaryGids: pulumi.decodeInput(
        map['secondaryGids'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeInt),
    );
  }
}
