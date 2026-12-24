// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'refresh_schedule_schedule_schedule_frequency.dart';

class const RefreshScheduleSchedule({
  /// Type of refresh that the dataset undergoes. Valid values are `INCREMENTAL_REFRESH` and `FULL_REFRESH`.
  required final pulumi.Input<String> refreshType,

  /// Configuration of the [schedule frequency](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_RefreshFrequency.html). See `scheduleFrequency` Block.
  required final pulumi.Input<RefreshScheduleScheduleScheduleFrequency>
  scheduleFrequency,

  /// Time after which the refresh schedule can be started, expressed in `YYYY-MM-DDTHH:MM:SS` format.
  final pulumi.Input<String?>? startAfterDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'refreshType': refreshType,
      'scheduleFrequency':
          pulumi.Input.mapInputValue<
            RefreshScheduleScheduleScheduleFrequency,
            Map<String, dynamic>
          >(scheduleFrequency, (value) => value.toMap()),
      'startAfterDateTime': ?startAfterDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      refreshType: pulumi.decodeInput(map['refreshType'], pulumi.decodeString),
      scheduleFrequency: pulumi.decodeObjectInput(
        map['scheduleFrequency'],
        RefreshScheduleScheduleScheduleFrequency.fromMap,
      ),
      startAfterDateTime: pulumi.decodeOptionalInput(
        map['startAfterDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
