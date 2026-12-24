// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_trigger_recurrence_response.dart';
import 'trigger_pipeline_reference_response.dart';

/// Trigger that creates pipeline runs periodically, on schedule.
class const ScheduleTriggerResponse({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// Pipelines that need to be started.
  final pulumi.Input<List<TriggerPipelineReferenceResponse>?>? pipelines,

  /// Recurrence schedule configuration.
  required final pulumi.Input<ScheduleTriggerRecurrenceResponse> recurrence,

  /// Indicates if trigger is running or not. Updated when Start/Stop APIs are called on the Trigger.
  required final pulumi.Input<String> runtimeState,

  /// Trigger type.
  /// Expected value is 'ScheduleTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'pipelines':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerPipelineReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerPipelineReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recurrence':
          pulumi.Input.mapInputValue<
            ScheduleTriggerRecurrenceResponse,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'runtimeState': runtimeState,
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
        (value) => pulumi.decodeObjectList(
          value,
          TriggerPipelineReferenceResponse.fromMap,
        ),
      ),
      recurrence: pulumi.decodeObjectInput(
        map['recurrence'],
        ScheduleTriggerRecurrenceResponse.fromMap,
      ),
      runtimeState: pulumi.decodeInput(
        map['runtimeState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
