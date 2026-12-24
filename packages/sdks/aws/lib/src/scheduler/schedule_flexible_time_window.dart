// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleFlexibleTimeWindow({
  /// Maximum time window during which a schedule can be invoked. Ranges from `1` to `1440` minutes.
  final pulumi.Input<int?>? maximumWindowInMinutes,

  /// Determines whether the schedule is invoked within a flexible time window. One of: `OFF`, `FLEXIBLE`.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumWindowInMinutes': ?maximumWindowInMinutes,
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumWindowInMinutes: pulumi.decodeOptionalInput(
        map['maximumWindowInMinutes'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
