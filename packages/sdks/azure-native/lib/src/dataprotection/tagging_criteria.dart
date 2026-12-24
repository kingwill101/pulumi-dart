// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_tag.dart';
import 'schedule_based_backup_criteria.dart';

/// Tagging criteria
class const TaggingCriteria({
  /// Criteria which decides whether the tag can be applied to a triggered backup.
  final pulumi.Input<List<ScheduleBasedBackupCriteria>?>? criteria,

  /// Specifies if tag is default.
  required final pulumi.Input<bool> isDefault,

  /// Retention tag information
  required final pulumi.Input<RetentionTag> tagInfo,

  /// Retention Tag priority.
  required final pulumi.Input<double> taggingPriority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduleBasedBackupCriteria>,
            List<Map<String, dynamic>>
          >(
            criteria,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduleBasedBackupCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDefault': isDefault,
      'tagInfo': pulumi.Input.mapInputValue<RetentionTag, Map<String, dynamic>>(
        tagInfo,
        (value) => value.toMap(),
      ),
      'taggingPriority': taggingPriority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criteria: pulumi.decodeOptionalInput(
        map['criteria'],
        (value) =>
            pulumi.decodeObjectList(value, ScheduleBasedBackupCriteria.fromMap),
      ),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      tagInfo: pulumi.decodeObjectInput(map['tagInfo'], RetentionTag.fromMap),
      taggingPriority: pulumi.decodeInput(
        map['taggingPriority'],
        pulumi.decodeNumber,
      ),
    );
  }
}
