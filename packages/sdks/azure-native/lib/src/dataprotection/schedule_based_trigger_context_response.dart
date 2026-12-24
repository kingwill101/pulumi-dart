// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_schedule_response.dart';
import 'tagging_criteria_response.dart';

/// Schedule based trigger context
class const ScheduleBasedTriggerContextResponse({
  /// Type of the specific object - used for deserializing
  /// Expected value is 'ScheduleBasedTriggerContext'.
  required final pulumi.Input<String> objectType,

  /// Schedule for this backup
  required final pulumi.Input<BackupScheduleResponse> schedule,

  /// List of tags that can be applicable for given schedule.
  required final pulumi.Input<List<TaggingCriteriaResponse>> taggingCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectType': objectType,
      'schedule':
          pulumi.Input.mapInputValue<
            BackupScheduleResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'taggingCriteria':
          pulumi.Input.mapInputValue<
            List<TaggingCriteriaResponse>,
            List<Map<String, dynamic>>
          >(
            taggingCriteria,
            (value) =>
                pulumi.Input.encodeList<
                  TaggingCriteriaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        BackupScheduleResponse.fromMap,
      ),
      taggingCriteria: pulumi.decodeInput(
        map['taggingCriteria'],
        (value) =>
            pulumi.decodeObjectList(value, TaggingCriteriaResponse.fromMap),
      ),
    );
  }
}
