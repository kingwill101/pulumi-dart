// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A quantity based policy specifies that a certain number of the most recent successful backups should be retained.
class const QuantityBasedRetentionAlloydbV1alpha({
  /// The number of backups to retain.
  final pulumi.Input<int?>? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
    );
  }
}
