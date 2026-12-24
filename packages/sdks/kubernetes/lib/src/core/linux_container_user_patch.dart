// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LinuxContainerUser represents user identity information in Linux containers
class const LinuxContainerUserPatch({
  /// GID is the primary gid initially attached to the first process in the container
  final pulumi.Input<int?>? gid,

  /// SupplementalGroups are the supplemental groups initially attached to the first process in the container
  final pulumi.Input<List<int>?>? supplementalGroups,

  /// UID is the primary uid initially attached to the first process in the container
  final pulumi.Input<int?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gid': ?gid,
      'supplementalGroups': ?supplementalGroups,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeOptionalInput(map['gid'], pulumi.decodeInt),
      supplementalGroups: pulumi.decodeOptionalInput(
        map['supplementalGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeInt),
    );
  }
}
