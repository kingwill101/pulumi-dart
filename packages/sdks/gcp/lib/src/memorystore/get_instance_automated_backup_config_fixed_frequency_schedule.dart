// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_automated_backup_config_fixed_frequency_schedule_start_time.dart';

class const GetInstanceAutomatedBackupConfigFixedFrequencySchedule({
  /// The start time of every automated backup in UTC.
  /// It must be set to the start of an hour. This field is required.
  required final pulumi.Input<
    List<GetInstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime>
  >
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTimes':
          pulumi.Input.mapInputValue<
            List<
              GetInstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime
            >,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime
              .fromMap,
        ),
      ),
    );
  }
}
