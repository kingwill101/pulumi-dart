// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxFunctionAppBackupSchedule({
  /// How often the backup is executed.
  required final pulumi.Input<int> frequencyInterval,

  /// The unit of time for how often the backup takes place.
  required final pulumi.Input<String> frequencyUnit,

  /// Does the service keep at least one backup, regardless of age of backup?
  required final pulumi.Input<bool> keepAtLeastOneBackup,

  /// The time the backup was last attempted.
  required final pulumi.Input<String> lastExecutionTime,

  /// After how many days backups are deleted.
  required final pulumi.Input<int> retentionPeriodDays,

  /// When the schedule starts working in RFC-3339 format.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequencyInterval': frequencyInterval,
      'frequencyUnit': frequencyUnit,
      'keepAtLeastOneBackup': keepAtLeastOneBackup,
      'lastExecutionTime': lastExecutionTime,
      'retentionPeriodDays': retentionPeriodDays,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequencyInterval: pulumi.decodeInput(
        map['frequencyInterval'],
        pulumi.decodeInt,
      ),
      frequencyUnit: pulumi.decodeInput(
        map['frequencyUnit'],
        pulumi.decodeString,
      ),
      keepAtLeastOneBackup: pulumi.decodeInput(
        map['keepAtLeastOneBackup'],
        pulumi.decodeBool,
      ),
      lastExecutionTime: pulumi.decodeInput(
        map['lastExecutionTime'],
        pulumi.decodeString,
      ),
      retentionPeriodDays: pulumi.decodeInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
