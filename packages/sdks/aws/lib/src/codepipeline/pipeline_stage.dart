// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_action.dart';
import 'pipeline_stage_before_entry.dart';
import 'pipeline_stage_on_failure.dart';
import 'pipeline_stage_on_success.dart';

class const PipelineStage({
  /// The action(s) to include in the stage. Defined as an `action` block below
  required final pulumi.Input<List<PipelineStageAction>> actions,

  /// The method to use when a stage allows entry. For example, configuring this field for conditions will allow entry to the stage when the conditions are met.
  final pulumi.Input<PipelineStageBeforeEntry?>? beforeEntry,

  /// The name of the stage.
  required final pulumi.Input<String> name,

  /// The method to use when a stage has not completed successfully. For example, configuring this field for rollback will roll back a failed stage automatically to the last successful pipeline execution in the stage.
  final pulumi.Input<PipelineStageOnFailure?>? onFailure,

  /// The method to use when a stage has succeeded. For example, configuring this field for conditions will allow the stage to succeed when the conditions are met.
  final pulumi.Input<PipelineStageOnSuccess?>? onSuccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<PipelineStageAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineStageAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'beforeEntry':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStageBeforeEntry,
            Map<String, dynamic>
          >(beforeEntry, (value) => value.toMap()),
      'name': name,
      'onFailure':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStageOnFailure,
            Map<String, dynamic>
          >(onFailure, (value) => value.toMap()),
      'onSuccess':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStageOnSuccess,
            Map<String, dynamic>
          >(onSuccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, PipelineStageAction.fromMap),
      ),
      beforeEntry: pulumi.decodeOptionalObjectInput(
        map['beforeEntry'],
        PipelineStageBeforeEntry.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onFailure: pulumi.decodeOptionalObjectInput(
        map['onFailure'],
        PipelineStageOnFailure.fromMap,
      ),
      onSuccess: pulumi.decodeOptionalObjectInput(
        map['onSuccess'],
        PipelineStageOnSuccess.fromMap,
      ),
    );
  }
}
