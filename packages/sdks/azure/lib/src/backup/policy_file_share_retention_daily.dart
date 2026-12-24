// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyFileShareRetentionDaily({
  /// The number of daily backups to keep. Must be between `1` and `200` (inclusive)
  required final pulumi.Input<int> count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(count: pulumi.decodeInput(map['count'], pulumi.decodeInt));
  }
}
