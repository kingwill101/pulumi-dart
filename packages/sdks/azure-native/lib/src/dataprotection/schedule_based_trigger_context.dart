// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_schedule.dart';
import 'tagging_criteria.dart';

/// Schedule based trigger context
class const ScheduleBasedTriggerContext({
  /// Type of the specific object - used for deserializing
  /// Expected value is 'ScheduleBasedTriggerContext'.
  required final pulumi.Input<String> objectType,

  /// Schedule for this backup
  required final pulumi.Input<BackupSchedule> schedule,

  /// List of tags that can be applicable for given schedule.
  required final pulumi.Input<List<TaggingCriteria>> taggingCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectType': objectType,
      'schedule':
          pulumi.Input.mapInputValue<BackupSchedule, Map<String, dynamic>>(
            schedule,
            (value) => value.toMap(),
          ),
      'taggingCriteria':
          pulumi.Input.mapInputValue<
            List<TaggingCriteria>,
            List<Map<String, dynamic>>
          >(
            taggingCriteria,
            (value) =>
                pulumi.Input.encodeList<TaggingCriteria, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        BackupSchedule.fromMap,
      ),
      taggingCriteria: pulumi.decodeInput(
        map['taggingCriteria'],
        (value) => pulumi.decodeObjectList(value, TaggingCriteria.fromMap),
      ),
    );
  }
}
