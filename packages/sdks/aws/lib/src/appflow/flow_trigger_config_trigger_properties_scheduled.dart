// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowTriggerConfigTriggerPropertiesScheduled({
  /// Whether a scheduled flow has an incremental data transfer or a complete data transfer for each flow run. Valid values are `Incremental` and `Complete`.
  final pulumi.Input<String?>? dataPullMode,

  /// Date range for the records to import from the connector in the first flow run. Must be a valid RFC3339 timestamp.
  final pulumi.Input<String?>? firstExecutionFrom,

  /// Scheduled end time for a schedule-triggered flow. Must be a valid RFC3339 timestamp.
  final pulumi.Input<String?>? scheduleEndTime,

  /// Scheduling expression that determines the rate at which the schedule runs, for example `rate(5minutes)`.
  required final pulumi.Input<String> scheduleExpression,

  /// Offset that is added to the time interval for a schedule-triggered flow. Maximum value of 36000.
  final pulumi.Input<int?>? scheduleOffset,

  /// Scheduled start time for a schedule-triggered flow. Must be a valid RFC3339 timestamp.
  final pulumi.Input<String?>? scheduleStartTime,

  /// Time zone used when referring to the date and time of a scheduled-triggered flow, such as `America/New_York`.
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPullMode': ?dataPullMode,
      'firstExecutionFrom': ?firstExecutionFrom,
      'scheduleEndTime': ?scheduleEndTime,
      'scheduleExpression': scheduleExpression,
      'scheduleOffset': ?scheduleOffset,
      'scheduleStartTime': ?scheduleStartTime,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPullMode: pulumi.decodeOptionalInput(
        map['dataPullMode'],
        pulumi.decodeString,
      ),
      firstExecutionFrom: pulumi.decodeOptionalInput(
        map['firstExecutionFrom'],
        pulumi.decodeString,
      ),
      scheduleEndTime: pulumi.decodeOptionalInput(
        map['scheduleEndTime'],
        pulumi.decodeString,
      ),
      scheduleExpression: pulumi.decodeInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
      scheduleOffset: pulumi.decodeOptionalInput(
        map['scheduleOffset'],
        pulumi.decodeInt,
      ),
      scheduleStartTime: pulumi.decodeOptionalInput(
        map['scheduleStartTime'],
        pulumi.decodeString,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
