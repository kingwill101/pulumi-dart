// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_backup_retention_policy.dart';
import 'configuration_backup_schedule_policy.dart';

class const ConfigurationBackup({
  /// The retention range in days of the backup policy. Defaults to `5`.
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// The name of the backup policy.
  final pulumi.Input<String?>? policyName,

  /// A `retentionPolicy` block as defined below.
  final pulumi.Input<ConfigurationBackupRetentionPolicy?>? retentionPolicy,

  /// A `schedulePolicy` block as defined below.
  final pulumi.Input<ConfigurationBackupSchedulePolicy?>? schedulePolicy,

  /// The timezone of the backup policy. Defaults to `UTC`.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instantRpRetentionRangeInDays': ?instantRpRetentionRangeInDays,
      'policyName': ?policyName,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationBackupRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'schedulePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationBackupSchedulePolicy,
            Map<String, dynamic>
          >(schedulePolicy, (value) => value.toMap()),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instantRpRetentionRangeInDays: pulumi.decodeOptionalInput(
        map['instantRpRetentionRangeInDays'],
        pulumi.decodeInt,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        ConfigurationBackupRetentionPolicy.fromMap,
      ),
      schedulePolicy: pulumi.decodeOptionalObjectInput(
        map['schedulePolicy'],
        ConfigurationBackupSchedulePolicy.fromMap,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
