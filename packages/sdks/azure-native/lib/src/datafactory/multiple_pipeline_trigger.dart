// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_pipeline_reference.dart';

/// Base class for all triggers that support one to many model for trigger to pipeline.
class const MultiplePipelineTrigger({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// Pipelines that need to be started.
  final pulumi.Input<List<TriggerPipelineReference>?>? pipelines,

  /// Trigger type.
  /// Expected value is 'MultiplePipelineTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'pipelines':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerPipelineReference>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerPipelineReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      pipelines: pulumi.decodeOptionalInput(
        map['pipelines'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerPipelineReference.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
