// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_automated_backup_config_fixed_frequency_schedule.dart';

class const GetInstanceAutomatedBackupConfig({
  /// Trigger automated backups at a fixed frequency.
  required final pulumi.Input<
    List<GetInstanceAutomatedBackupConfigFixedFrequencySchedule>
  >
  fixedFrequencySchedules,

  /// How long to keep automated backups before the backups are deleted.
  /// The value should be between 1 day and 365 days. If not specified, the default value is 35 days.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s". The defaultValue is "3024000s"
  required final pulumi.Input<String> retention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedFrequencySchedules':
          pulumi.Input.mapInputValue<
            List<GetInstanceAutomatedBackupConfigFixedFrequencySchedule>,
            List<Map<String, dynamic>>
          >(
            fixedFrequencySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutomatedBackupConfigFixedFrequencySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retention': retention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedFrequencySchedules: pulumi.decodeInput(
        map['fixedFrequencySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutomatedBackupConfigFixedFrequencySchedule.fromMap,
        ),
      ),
      retention: pulumi.decodeInput(map['retention'], pulumi.decodeString),
    );
  }
}
