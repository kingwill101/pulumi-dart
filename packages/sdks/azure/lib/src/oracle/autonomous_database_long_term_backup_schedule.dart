// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseLongTermBackupSchedule({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> repeatCadence,
  required final pulumi.Input<int> retentionPeriodInDays,
  required final pulumi.Input<String> timeOfBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'repeatCadence': repeatCadence,
      'retentionPeriodInDays': retentionPeriodInDays,
      'timeOfBackup': timeOfBackup,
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
      timeOfBackup: pulumi.decodeInput(
        map['timeOfBackup'],
        pulumi.decodeString,
      ),
    );
  }
}
