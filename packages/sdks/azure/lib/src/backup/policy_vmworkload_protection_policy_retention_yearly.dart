// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMWorkloadProtectionPolicyRetentionYearly({
  /// The number of yearly backups to keep. Possible values are between `1` and `99`
  required final pulumi.Input<int> count,

  /// The retention schedule format type for yearly retention policy. Possible values are `Daily` and `Weekly`.
  required final pulumi.Input<String> formatType,

  /// The monthday backups to retain. Possible values are between `0` and `28`.
  final pulumi.Input<List<int>?>? monthdays,

  /// The months of the year to retain backups of. Possible values are `January`, `February`, `March`, `April`, `May`, `June`, `July`, `August`, `September`, `October`, `November` and `December`.
  required final pulumi.Input<List<String>> months,

  /// The weekday backups to retain. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`.
  final pulumi.Input<List<String>?>? weekdays,

  /// The weeks of the month to retain backups of. Possible values are `First`, `Second`, `Third`, `Fourth`, `Last`.
  final pulumi.Input<List<String>?>? weeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'formatType': formatType,
      'monthdays': ?monthdays,
      'months': months,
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
      months: pulumi.decodeInput(
        map['months'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
