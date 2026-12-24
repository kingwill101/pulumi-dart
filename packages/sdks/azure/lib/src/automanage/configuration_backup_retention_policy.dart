// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_backup_retention_policy_daily_schedule.dart';
import 'configuration_backup_retention_policy_weekly_schedule.dart';

class const ConfigurationBackupRetentionPolicy({
  /// A `dailySchedule` block as defined below.
  final pulumi.Input<ConfigurationBackupRetentionPolicyDailySchedule?>?
  dailySchedule,

  /// The retention policy type of the backup policy. Possible value is `LongTermRetentionPolicy`. Defaults to `LongTermRetentionPolicy`.
  final pulumi.Input<String?>? retentionPolicyType,

  /// A `weeklySchedule` block as defined below.
  final pulumi.Input<ConfigurationBackupRetentionPolicyWeeklySchedule?>?
  weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationBackupRetentionPolicyDailySchedule,
            Map<String, dynamic>
          >(dailySchedule, (value) => value.toMap()),
      'retentionPolicyType': ?retentionPolicyType,
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationBackupRetentionPolicyWeeklySchedule,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailySchedule: pulumi.decodeOptionalObjectInput(
        map['dailySchedule'],
        ConfigurationBackupRetentionPolicyDailySchedule.fromMap,
      ),
      retentionPolicyType: pulumi.decodeOptionalInput(
        map['retentionPolicyType'],
        pulumi.decodeString,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        ConfigurationBackupRetentionPolicyWeeklySchedule.fromMap,
      ),
    );
  }
}
