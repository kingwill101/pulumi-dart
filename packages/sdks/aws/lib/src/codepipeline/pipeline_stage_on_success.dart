// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_on_success_condition.dart';

class const PipelineStageOnSuccess({
  /// The conditions that are success conditions. Defined as a `condition` block below.
  required final pulumi.Input<PipelineStageOnSuccessCondition> condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            PipelineStageOnSuccessCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        PipelineStageOnSuccessCondition.fromMap,
      ),
    );
  }
}
