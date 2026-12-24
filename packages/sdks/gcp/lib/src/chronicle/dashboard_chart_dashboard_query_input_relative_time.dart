// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardQueryInputRelativeTime({
  /// (Required)
  required final pulumi.Input<String> startTimeVal,

  /// The time unit for the relative range.
  /// Possible values are: `SECOND`, `MINUTE`, `HOUR`, `DAY`, `WEEK`, `MONTH`, `YEAR`.
  required final pulumi.Input<String> timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTimeVal': startTimeVal,
      'timeUnit': timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTimeVal: pulumi.decodeInput(
        map['startTimeVal'],
        pulumi.decodeString,
      ),
      timeUnit: pulumi.decodeInput(map['timeUnit'], pulumi.decodeString),
    );
  }
}
