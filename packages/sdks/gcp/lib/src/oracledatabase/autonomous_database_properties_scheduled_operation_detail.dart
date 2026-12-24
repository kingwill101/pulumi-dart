// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autonomous_database_properties_scheduled_operation_detail_start_time.dart';
import 'autonomous_database_properties_scheduled_operation_detail_stop_time.dart';

class const AutonomousDatabasePropertiesScheduledOperationDetail({
  /// Possible values:
  /// DAY_OF_WEEK_UNSPECIFIED
  /// MONDAY
  /// TUESDAY
  /// WEDNESDAY
  /// THURSDAY
  /// FRIDAY
  /// SATURDAY
  /// SUNDAY
  final pulumi.Input<String?>? dayOfWeek,

  /// Represents a time of day. The date and time zone are either not significant
  /// or are specified elsewhere. An API may choose to allow leap seconds. Related
  /// types are google.type.Date and 'google.protobuf.Timestamp'.
  final pulumi.Input<
    List<AutonomousDatabasePropertiesScheduledOperationDetailStartTime>?
  >?
  startTimes,

  /// Represents a time of day. The date and time zone are either not significant
  /// or are specified elsewhere. An API may choose to allow leap seconds. Related
  /// types are google.type.Date and 'google.protobuf.Timestamp'.
  final pulumi.Input<
    List<AutonomousDatabasePropertiesScheduledOperationDetailStopTime>?
  >?
  stopTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': ?dayOfWeek,
      'startTimes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutonomousDatabasePropertiesScheduledOperationDetailStartTime>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabasePropertiesScheduledOperationDetailStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stopTimes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutonomousDatabasePropertiesScheduledOperationDetailStopTime>,
            List<Map<String, dynamic>>
          >(
            stopTimes,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabasePropertiesScheduledOperationDetailStopTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeOptionalInput(
        map['dayOfWeek'],
        pulumi.decodeString,
      ),
      startTimes: pulumi.decodeOptionalInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabasePropertiesScheduledOperationDetailStartTime.fromMap,
        ),
      ),
      stopTimes: pulumi.decodeOptionalInput(
        map['stopTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabasePropertiesScheduledOperationDetailStopTime.fromMap,
        ),
      ),
    );
  }
}
