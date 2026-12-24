// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabaseCloneFromDatabaseLongTermBackupSchedule({
  /// A boolean value that indicates if long-term backup is enabled/disabled.
  required final pulumi.Input<bool> enabled,

  /// The frequency for automated long-term backups.
  required final pulumi.Input<String> repeatCadence,

  /// The retention period in days for Autonomous database backup.
  required final pulumi.Input<int> retentionPeriodInDays,

  /// The timestamp in which the backup would be made.
  required final pulumi.Input<String> timeOfBackupInUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'repeatCadence': repeatCadence,
      'retentionPeriodInDays': retentionPeriodInDays,
      'timeOfBackupInUtc': timeOfBackupInUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      repeatCadence: pulumi.decodeInput(
        map['repeatCadence'],
        pulumi.decodeString,
      ),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      timeOfBackupInUtc: pulumi.decodeInput(
        map['timeOfBackupInUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
