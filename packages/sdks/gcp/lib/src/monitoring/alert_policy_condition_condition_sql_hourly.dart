// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionSqlHourly({
  /// The number of minutes after the hour (in UTC) to run the query.
  /// Must be greater than or equal to 0 minutes and less than or equal to
  /// 59 minutes.  If left unspecified, then an arbitrary offset is used.
  final pulumi.Input<int?>? minuteOffset,

  /// Number of hours between runs. The interval must be greater than or
  /// equal to 1 hour and less than or equal to 48 hours.
  required final pulumi.Input<int> periodicity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minuteOffset': ?minuteOffset,
      'periodicity': periodicity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minuteOffset: pulumi.decodeOptionalInput(
        map['minuteOffset'],
        pulumi.decodeInt,
      ),
      periodicity: pulumi.decodeInput(map['periodicity'], pulumi.decodeInt),
    );
  }
}
