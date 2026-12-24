// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upload_limit_weekly_recurrence_response.dart';

/// The WAN-link upload limit schedule. Overlapping recurrences are not allowed.
class const UploadLimitScheduleResponse({
  /// The set of weekly repeating recurrences of the WAN-link upload limit schedule.
  final pulumi.Input<List<UploadLimitWeeklyRecurrenceResponse>?>?
  weeklyRecurrences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weeklyRecurrences':
          ?pulumi.Input.mapOptionalInputValue<
            List<UploadLimitWeeklyRecurrenceResponse>,
            List<Map<String, dynamic>>
          >(
            weeklyRecurrences,
            (value) =>
                pulumi.Input.encodeList<
                  UploadLimitWeeklyRecurrenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      weeklyRecurrences: pulumi.decodeOptionalInput(
        map['weeklyRecurrences'],
        (value) => pulumi.decodeObjectList(
          value,
          UploadLimitWeeklyRecurrenceResponse.fromMap,
        ),
      ),
    );
  }
}
