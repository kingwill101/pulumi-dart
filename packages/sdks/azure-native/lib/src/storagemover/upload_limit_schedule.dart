// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upload_limit_weekly_recurrence.dart';

/// The WAN-link upload limit schedule. Overlapping recurrences are not allowed.
class const UploadLimitSchedule({
  /// The set of weekly repeating recurrences of the WAN-link upload limit schedule.
  final pulumi.Input<List<UploadLimitWeeklyRecurrence>?>? weeklyRecurrences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weeklyRecurrences':
          ?pulumi.Input.mapOptionalInputValue<
            List<UploadLimitWeeklyRecurrence>,
            List<Map<String, dynamic>>
          >(
            weeklyRecurrences,
            (value) =>
                pulumi.Input.encodeList<
                  UploadLimitWeeklyRecurrence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      weeklyRecurrences: pulumi.decodeOptionalInput(
        map['weeklyRecurrences'],
        (value) =>
            pulumi.decodeObjectList(value, UploadLimitWeeklyRecurrence.fromMap),
      ),
    );
  }
}
