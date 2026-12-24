// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_before_entry_condition.dart';

class const PipelineStageBeforeEntry({
  /// The conditions that are configured as entry condition. Defined as a `condition` block below.
  required final pulumi.Input<PipelineStageBeforeEntryCondition> condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            PipelineStageBeforeEntryCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        PipelineStageBeforeEntryCondition.fromMap,
      ),
    );
  }
}
