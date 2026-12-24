// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DiskAsyncReplicationSecondaryDisk({
  /// The secondary disk.
  required final pulumi.Input<String> disk,

  /// Output-only. Status of replication on the secondary disk.
  ///
  /// - - -
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disk': disk, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
