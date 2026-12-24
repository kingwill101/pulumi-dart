// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMWorkloadProtectionPolicyRetentionMonthly({
  /// The number of monthly backups to keep. Must be between `1` and `1188`.
  required final pulumi.Input<int> count,

  /// The retention schedule format type for monthly retention policy. Possible values are `Daily` and `Weekly`.
  required final pulumi.Input<String> formatType,

  /// The monthday backups to retain. Possible values are between `0` and `28`.
  final pulumi.Input<List<int>?>? monthdays,

  /// The weekday backups to retain. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`.
  final pulumi.Input<List<String>?>? weekdays,

  /// The weeks of the month to retain backups of. Possible values are `First`, `Second`, `Third`, `Fourth` and `Last`.
  final pulumi.Input<List<String>?>? weeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'formatType': formatType,
      'monthdays': ?monthdays,
      'weekdays': ?weekdays,
      'weeks': ?weeks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      formatType: pulumi.decodeInput(map['formatType'], pulumi.decodeString),
      monthdays: pulumi.decodeOptionalInput(
        map['monthdays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      weekdays: pulumi.decodeOptionalInput(
        map['weekdays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weeks: pulumi.decodeOptionalInput(
        map['weeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
