// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_reference.dart';
import 'trigger_pipeline_reference.dart';

/// Trigger that allows the referenced pipeline to depend on other pipeline runs based on runDimension Name/Value pairs. Upstream pipelines should declare the same runDimension Name and their runs should have the values for those runDimensions. The referenced pipeline run would be triggered if the values for the runDimension match for all upstream pipeline runs.
class const ChainingTrigger({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Upstream Pipelines.
  required final pulumi.Input<List<PipelineReference>> dependsOn,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// Pipeline for which runs are created when all upstream pipelines complete successfully.
  required final pulumi.Input<TriggerPipelineReference> pipeline,

  /// Run Dimension property that needs to be emitted by upstream pipelines.
  required final pulumi.Input<String> runDimension,

  /// Trigger type.
  /// Expected value is 'ChainingTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'dependsOn':
          pulumi.Input.mapInputValue<
            List<PipelineReference>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'pipeline':
          pulumi.Input.mapInputValue<
            TriggerPipelineReference,
            Map<String, dynamic>
          >(pipeline, (value) => value.toMap()),
      'runDimension': runDimension,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      dependsOn: pulumi.decodeInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, PipelineReference.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      pipeline: pulumi.decodeObjectInput(
        map['pipeline'],
        TriggerPipelineReference.fromMap,
      ),
      runDimension: pulumi.decodeInput(
        map['runDimension'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
