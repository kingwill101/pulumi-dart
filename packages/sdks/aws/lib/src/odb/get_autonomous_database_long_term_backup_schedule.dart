// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabaseLongTermBackupSchedule({
  /// Whether the resource pool is disabled.
  required final pulumi.Input<bool> isDisabled,

  /// Backup cadence.
  required final pulumi.Input<String> repeatCadence,

  /// Backup retention period in days.
  required final pulumi.Input<int> retentionPeriodInDays,

  /// Backup date and time.
  required final pulumi.Input<String> timeOfBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDisabled': isDisabled,
      'repeatCadence': repeatCadence,
      'retentionPeriodInDays': retentionPeriodInDays,
      'timeOfBackup': timeOfBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDisabled: pulumi.decodeInput(map['isDisabled'], pulumi.decodeBool),
      repeatCadence: pulumi.decodeInput(
        map['repeatCadence'],
        pulumi.decodeString,
      ),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      timeOfBackup: pulumi.decodeInput(
        map['timeOfBackup'],
        pulumi.decodeString,
      ),
    );
  }
}
