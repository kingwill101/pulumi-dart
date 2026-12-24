// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_backup_retention_policy_weekly_schedule_retention_duration.dart';

class const ConfigurationBackupRetentionPolicyWeeklySchedule({
  /// A `retentionDuration` block as defined below.
  final pulumi.Input<
    ConfigurationBackupRetentionPolicyWeeklyScheduleRetentionDuration?
  >?
  retentionDuration,

  /// The retention times of the backup policy.
  final pulumi.Input<List<String>?>? retentionTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionDuration':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationBackupRetentionPolicyWeeklyScheduleRetentionDuration,
            Map<String, dynamic>
          >(retentionDuration, (value) => value.toMap()),
      'retentionTimes': ?retentionTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionDuration: pulumi.decodeOptionalObjectInput(
        map['retentionDuration'],
        ConfigurationBackupRetentionPolicyWeeklyScheduleRetentionDuration
            .fromMap,
      ),
      retentionTimes: pulumi.decodeOptionalInput(
        map['retentionTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
