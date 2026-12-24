// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_automated_backup_config_fixed_frequency_schedule.dart';

class const GetClusterAutomatedBackupConfig({
  /// Trigger automated backups at a fixed frequency.
  required final pulumi.Input<
    List<GetClusterAutomatedBackupConfigFixedFrequencySchedule>
  >
  fixedFrequencySchedules,

  /// How long to keep automated backups before the backups are deleted.
  /// The value should be between 1 day and 365 days. If not specified, the default value is 35 days.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> retention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedFrequencySchedules':
          pulumi.Input.mapInputValue<
            List<GetClusterAutomatedBackupConfigFixedFrequencySchedule>,
            List<Map<String, dynamic>>
          >(
            fixedFrequencySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterAutomatedBackupConfigFixedFrequencySchedule,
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
          GetClusterAutomatedBackupConfigFixedFrequencySchedule.fromMap,
        ),
      ),
      retention: pulumi.decodeInput(map['retention'], pulumi.decodeString),
    );
  }
}
