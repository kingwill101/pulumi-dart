// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyFileShareRetentionWeekly({
  /// The number of daily backups to keep. Must be between `1` and `200` (inclusive)
  required final pulumi.Input<int> count,

  /// The weekday backups to retain. Must be one of `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`.
  required final pulumi.Input<List<String>> weekdays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'weekdays': weekdays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      weekdays: pulumi.decodeInput(
        map['weekdays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
