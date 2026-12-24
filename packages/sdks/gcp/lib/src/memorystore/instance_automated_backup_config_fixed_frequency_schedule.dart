// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_automated_backup_config_fixed_frequency_schedule_start_time.dart';

class const InstanceAutomatedBackupConfigFixedFrequencySchedule({
  /// The start time of every automated backup in UTC.
  /// It must be set to the start of an hour. This field is required.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime
  >
  startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTime':
          pulumi.Input.mapInputValue<
            InstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        InstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime.fromMap,
      ),
    );
  }
}
