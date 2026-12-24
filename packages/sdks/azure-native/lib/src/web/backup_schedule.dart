// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frequency_unit.dart';

/// Description of a backup schedule. Describes how often should be the backup performed and what should be the retention policy.
class BackupSchedule {
  /// How often the backup should be executed (e.g. for weekly backup, this should be set to 7 and FrequencyUnit should be set to Day)
  final pulumi.Input<int> frequencyInterval;

  /// The unit of time for how often the backup should be executed (e.g. for weekly backup, this should be set to Day and FrequencyInterval should be set to 7)
  final pulumi.Input<FrequencyUnit> frequencyUnit;

  /// True if the retention policy should always keep at least one backup in the storage account, regardless how old it is; false otherwise.
  final pulumi.Input<bool> keepAtLeastOneBackup;

  /// After how many days backups should be deleted.
  final pulumi.Input<int> retentionPeriodInDays;

  /// When the schedule should start working.
  final pulumi.Input<String?>? startTime;

  /// Creates a new [BackupSchedule].
  /// [frequencyInterval] How often the backup should be executed (e.g. for weekly backup, this should be set to 7 and FrequencyUnit should be set to Day)
  /// [frequencyUnit] The unit of time for how often the backup should be executed (e.g. for weekly backup, this should be set to Day and FrequencyInterval should be set to 7)
  /// [keepAtLeastOneBackup] True if the retention policy should always keep at least one backup in the storage account, regardless how old it is; false otherwise.
  /// [retentionPeriodInDays] After how many days backups should be deleted.
  /// [startTime] When the schedule should start working.
  new({
    pulumi.Input<int>? frequencyInterval,
    pulumi.Input<FrequencyUnit>? frequencyUnit,
    pulumi.Input<bool>? keepAtLeastOneBackup,
    pulumi.Input<int>? retentionPeriodInDays,
    this.startTime,
  }) : frequencyInterval = frequencyInterval ?? pulumi.Input.fromValue(7),
       frequencyUnit =
           frequencyUnit ??
           pulumi.Input.fromValue(FrequencyUnit.fromValue('Day')),
       keepAtLeastOneBackup =
           keepAtLeastOneBackup ?? pulumi.Input.fromValue(true),
       retentionPeriodInDays =
           retentionPeriodInDays ?? pulumi.Input.fromValue(30);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequencyInterval': frequencyInterval,
      'frequencyUnit': pulumi.Input.mapInputValue<FrequencyUnit, String>(
        frequencyUnit,
        (value) => value.wireValue,
      ),
      'keepAtLeastOneBackup': keepAtLeastOneBackup,
      'retentionPeriodInDays': retentionPeriodInDays,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequencyInterval: pulumi.decodeInput(
        map['frequencyInterval'],
        pulumi.decodeInt,
      ),
      frequencyUnit: pulumi.decodeEnumInput(
        map['frequencyUnit'],
        FrequencyUnit.fromValue,
      ),
      keepAtLeastOneBackup: pulumi.decodeInput(
        map['keepAtLeastOneBackup'],
        pulumi.decodeBool,
      ),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
