// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterPersistenceConfigAofConfig({
  /// Optional. Available fsync modes.
  ///
  /// - NO - Do not explicitly call fsync(). Rely on OS defaults.
  /// - EVERYSEC - Call fsync() once per second in a background thread. A balance between performance and durability.
  /// - ALWAYS - Call fsync() for earch write command. Possible values: ["APPEND_FSYNC_UNSPECIFIED", "NO", "EVERYSEC", "ALWAYS"]
  required final pulumi.Input<String> appendFsync,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appendFsync': appendFsync};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendFsync: pulumi.decodeInput(map['appendFsync'], pulumi.decodeString),
    );
  }
}
