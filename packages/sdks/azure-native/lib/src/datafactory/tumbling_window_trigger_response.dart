// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_policy_response.dart';
import 'trigger_pipeline_reference_response.dart';

/// Trigger that schedules pipeline runs for all fixed time interval windows from a start time without gaps and also supports backfill scenarios (when start time is in the past).
class const TumblingWindowTriggerResponse({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Specifies how long the trigger waits past due time before triggering new run. It doesn't alter window start and end time. The default is 0. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? delay,

  /// Triggers that this trigger depends on. Only tumbling window triggers are supported.
  final pulumi.Input<List<dynamic>?>? dependsOn,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// The end time for the time period for the trigger during which events are fired for windows that are ready. Only UTC time is currently supported.
  final pulumi.Input<String?>? endTime,

  /// The frequency of the time windows.
  required final pulumi.Input<String> frequency,

  /// The interval of the time windows. The minimum interval allowed is 15 Minutes.
  required final pulumi.Input<int> interval,

  /// The max number of parallel time windows (ready for execution) for which a new run is triggered.
  required final pulumi.Input<int> maxConcurrency,

  /// Pipeline for which runs are created when an event is fired for trigger window that is ready.
  required final pulumi.Input<TriggerPipelineReferenceResponse> pipeline,

  /// Retry policy that will be applied for failed pipeline runs.
  final pulumi.Input<RetryPolicyResponse?>? retryPolicy,

  /// Indicates if trigger is running or not. Updated when Start/Stop APIs are called on the Trigger.
  required final pulumi.Input<String> runtimeState,

  /// The start time for the time period for the trigger during which events are fired for windows that are ready. Only UTC time is currently supported.
  required final pulumi.Input<String> startTime,

  /// Trigger type.
  /// Expected value is 'TumblingWindowTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'delay': ?delay,
      'dependsOn': ?dependsOn,
      'description': ?description,
      'endTime': ?endTime,
      'frequency': frequency,
      'interval': interval,
      'maxConcurrency': maxConcurrency,
      'pipeline':
          pulumi.Input.mapInputValue<
            TriggerPipelineReferenceResponse,
            Map<String, dynamic>
          >(pipeline, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicyResponse,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'runtimeState': runtimeState,
      'startTime': startTime,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      delay: pulumi.decodeOptionalInput(map['delay'], (value) => value),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      maxConcurrency: pulumi.decodeInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      pipeline: pulumi.decodeObjectInput(
        map['pipeline'],
        TriggerPipelineReferenceResponse.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicyResponse.fromMap,
      ),
      runtimeState: pulumi.decodeInput(
        map['runtimeState'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
