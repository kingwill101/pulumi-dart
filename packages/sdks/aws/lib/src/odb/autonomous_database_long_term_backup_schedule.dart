// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseLongTermBackupSchedule({
  /// Whether the long-term backup schedule is disabled.
  final pulumi.Input<bool?>? isDisabled,

  /// Backup cadence. Valid values are `ONE_TIME`, `WEEKLY`, `MONTHLY`, and `YEARLY`.
  final pulumi.Input<String?>? repeatCadence,

  /// Backup retention period. Valid values are from `90` through `3650`.
  final pulumi.Input<int?>? retentionPeriodInDays,

  /// RFC3339 timestamp at which the backup is taken.
  final pulumi.Input<String?>? timeOfBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDisabled': ?isDisabled,
      'repeatCadence': ?repeatCadence,
      'retentionPeriodInDays': ?retentionPeriodInDays,
      'timeOfBackup': ?timeOfBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDisabled: pulumi.decodeOptionalInput(
        map['isDisabled'],
        pulumi.decodeBool,
      ),
      repeatCadence: pulumi.decodeOptionalInput(
        map['repeatCadence'],
        pulumi.decodeString,
      ),
      retentionPeriodInDays: pulumi.decodeOptionalInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      timeOfBackup: pulumi.decodeOptionalInput(
        map['timeOfBackup'],
        pulumi.decodeString,
      ),
    );
  }
}
