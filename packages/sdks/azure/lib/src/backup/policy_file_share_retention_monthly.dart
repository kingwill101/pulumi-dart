// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyFileShareRetentionMonthly({
  /// The number of monthly backups to keep. Must be between `1` and `120`
  required final pulumi.Input<int> count,

  /// The days of the month to retain backups of. Must be between `1` and `31`.
  final pulumi.Input<List<int>?>? days,

  /// Including the last day of the month, default to `false`.
  ///
  /// &gt; **Note:** Either `weekdays` and `weeks` or `days` and `includeLastDays` must be specified.
  final pulumi.Input<bool?>? includeLastDays,

  /// The weekday backups to retain . Must be one of `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`.
  final pulumi.Input<List<String>?>? weekdays,

  /// The weeks of the month to retain backups of. Must be one of `First`, `Second`, `Third`, `Fourth`, `Last`.
  final pulumi.Input<List<String>?>? weeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'days': ?days,
      'includeLastDays': ?includeLastDays,
      'weekdays': ?weekdays,
      'weeks': ?weeks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      days: pulumi.decodeOptionalInput(
        map['days'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      includeLastDays: pulumi.decodeOptionalInput(
        map['includeLastDays'],
        pulumi.decodeBool,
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
