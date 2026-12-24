// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_job_schedule_schedule_end_date.dart';
import 'transfer_job_schedule_schedule_start_date.dart';
import 'transfer_job_schedule_start_time_of_day.dart';

class const TransferJobSchedule({
  /// Interval between the start of each scheduled transfer. If unspecified, the default value is 24 hours. This value may not be less than 1 hour. A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? repeatInterval,

  /// The last day the recurring transfer will be run. If `scheduleEndDate` is the same as `scheduleStartDate`, the transfer will be executed only once. Structure documented below.
  final pulumi.Input<TransferJobScheduleScheduleEndDate?>? scheduleEndDate,

  /// The first day the recurring transfer is scheduled to run. If `scheduleStartDate` is in the past, the transfer will run for the first time on the following day. Structure documented below.
  required final pulumi.Input<TransferJobScheduleScheduleStartDate>
  scheduleStartDate,

  /// The time in UTC at which the transfer will be scheduled to start in a day. Transfers may start later than this time. If not specified, recurring and one-time transfers that are scheduled to run today will run immediately; recurring transfers that are scheduled to run on a future date will start at approximately midnight UTC on that date. Note that when configuring a transfer with the Cloud Platform Console, the transfer's start time in a day is specified in your local timezone. Structure documented below.
  final pulumi.Input<TransferJobScheduleStartTimeOfDay?>? startTimeOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repeatInterval': ?repeatInterval,
      'scheduleEndDate':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobScheduleScheduleEndDate,
            Map<String, dynamic>
          >(scheduleEndDate, (value) => value.toMap()),
      'scheduleStartDate':
          pulumi.Input.mapInputValue<
            TransferJobScheduleScheduleStartDate,
            Map<String, dynamic>
          >(scheduleStartDate, (value) => value.toMap()),
      'startTimeOfDay':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobScheduleStartTimeOfDay,
            Map<String, dynamic>
          >(startTimeOfDay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repeatInterval: pulumi.decodeOptionalInput(
        map['repeatInterval'],
        pulumi.decodeString,
      ),
      scheduleEndDate: pulumi.decodeOptionalObjectInput(
        map['scheduleEndDate'],
        TransferJobScheduleScheduleEndDate.fromMap,
      ),
      scheduleStartDate: pulumi.decodeObjectInput(
        map['scheduleStartDate'],
        TransferJobScheduleScheduleStartDate.fromMap,
      ),
      startTimeOfDay: pulumi.decodeOptionalObjectInput(
        map['startTimeOfDay'],
        TransferJobScheduleStartTimeOfDay.fromMap,
      ),
    );
  }
}
