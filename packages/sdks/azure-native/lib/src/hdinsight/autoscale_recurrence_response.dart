// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_schedule_response.dart';

/// Schedule-based autoscale request parameters
class const AutoscaleRecurrenceResponse({
  /// Array of schedule-based autoscale rules
  final pulumi.Input<List<AutoscaleScheduleResponse>?>? schedule,

  /// The time zone for the autoscale schedule times
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoscaleScheduleResponse>,
            List<Map<String, dynamic>>
          >(
            schedule,
            (value) =>
                pulumi.Input.encodeList<
                  AutoscaleScheduleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        (value) =>
            pulumi.decodeObjectList(value, AutoscaleScheduleResponse.fromMap),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
