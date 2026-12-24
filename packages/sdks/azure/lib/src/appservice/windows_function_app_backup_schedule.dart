// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppBackupSchedule({
  /// How often the backup should be executed (e.g. for weekly backup, this should be set to `7` and `frequencyUnit` should be set to `Day`).
  ///
  /// &gt; **Note:** Not all intervals are supported on all Windows Function App SKUs. Please refer to the official documentation for appropriate values.
  required final pulumi.Input<int> frequencyInterval,

  /// The unit of time for how often the backup should take place. Possible values include: `Day` and `Hour`.
  required final pulumi.Input<String> frequencyUnit,

  /// Should the service keep at least one backup, regardless of age of backup. Defaults to `false`.
  final pulumi.Input<bool?>? keepAtLeastOneBackup,

  /// The time the backup was last attempted.
  final pulumi.Input<String?>? lastExecutionTime,

  /// After how many days backups should be deleted. Defaults to `30`.
  final pulumi.Input<int?>? retentionPeriodDays,

  /// When the schedule should start working in RFC-3339 format.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequencyInterval': frequencyInterval,
      'frequencyUnit': frequencyUnit,
      'keepAtLeastOneBackup': ?keepAtLeastOneBackup,
      'lastExecutionTime': ?lastExecutionTime,
      'retentionPeriodDays': ?retentionPeriodDays,
      'startTime': ?startTime,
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
      keepAtLeastOneBackup: pulumi.decodeOptionalInput(
        map['keepAtLeastOneBackup'],
        pulumi.decodeBool,
      ),
      lastExecutionTime: pulumi.decodeOptionalInput(
        map['lastExecutionTime'],
        pulumi.decodeString,
      ),
      retentionPeriodDays: pulumi.decodeOptionalInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
