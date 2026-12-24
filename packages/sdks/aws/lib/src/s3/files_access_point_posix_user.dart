// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilesAccessPointPosixUser({
  /// POSIX group ID. Changing this value forces replacement.
  required final pulumi.Input<int> gid,

  /// Set of secondary POSIX group IDs. Changing this value forces replacement.
  final pulumi.Input<List<int>?>? secondaryGids,

  /// POSIX user ID. Changing this value forces replacement.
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
