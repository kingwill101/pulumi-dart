// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DEPRECATED.
class const RollbackConfigPatch({
  /// The revision to rollback to. If set to 0, rollback to the last revision.
  final pulumi.Input<int?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'revision': ?revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
    );
  }
}
