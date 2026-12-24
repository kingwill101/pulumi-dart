// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMWorkloadProtectionPolicyRetentionWeekly({
  /// The number of weekly backups to keep. Possible values are between `1` and `5163`.
  required final pulumi.Input<int> count,

  /// The weekday backups to retain. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`.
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
