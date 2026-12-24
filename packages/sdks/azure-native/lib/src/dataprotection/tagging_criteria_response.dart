// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_tag_response.dart';
import 'schedule_based_backup_criteria_response.dart';

/// Tagging criteria
class const TaggingCriteriaResponse({
  /// Criteria which decides whether the tag can be applied to a triggered backup.
  final pulumi.Input<List<ScheduleBasedBackupCriteriaResponse>?>? criteria,

  /// Specifies if tag is default.
  required final pulumi.Input<bool> isDefault,

  /// Retention tag information
  required final pulumi.Input<RetentionTagResponse> tagInfo,

  /// Retention Tag priority.
  required final pulumi.Input<double> taggingPriority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduleBasedBackupCriteriaResponse>,
            List<Map<String, dynamic>>
          >(
            criteria,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduleBasedBackupCriteriaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDefault': isDefault,
      'tagInfo':
          pulumi.Input.mapInputValue<
            RetentionTagResponse,
            Map<String, dynamic>
          >(tagInfo, (value) => value.toMap()),
      'taggingPriority': taggingPriority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criteria: pulumi.decodeOptionalInput(
        map['criteria'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduleBasedBackupCriteriaResponse.fromMap,
        ),
      ),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      tagInfo: pulumi.decodeObjectInput(
        map['tagInfo'],
        RetentionTagResponse.fromMap,
      ),
      taggingPriority: pulumi.decodeInput(
        map['taggingPriority'],
        pulumi.decodeNumber,
      ),
    );
  }
}
