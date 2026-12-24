// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_tumbling_window_pipeline.dart';
import 'trigger_tumbling_window_retry.dart';
import 'trigger_tumbling_window_trigger_dependency.dart';

/// {@template pulumi_datafactory_trigger_tumbling_window_trigger_tumbling_window_args_doc}
/// The set of arguments for TriggerTumblingWindow.
/// {@endtemplate}
/// {@macro pulumi_datafactory_trigger_tumbling_window_trigger_tumbling_window_args_doc}
class const TriggerTumblingWindowArgs({
  /// Specifies if the Data Factory Tumbling Window Trigger is activated. Defaults to `true`.
  final pulumi.Input<bool?>? activated,

  /// A map of additional properties to associate with the Data Factory Tumbling Window Trigger.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Tumbling Window Trigger.
  final pulumi.Input<List<String>?>? annotations,

  /// The ID of Data Factory in which to associate the Trigger with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// Specifies how long the trigger waits before triggering new run. formatted as an `D.HH:MM:SS`.
  final pulumi.Input<String?>? delay,

  /// The description for the Data Factory Tumbling Window Trigger.
  final pulumi.Input<String?>? description,

  /// Specifies the end time of Tumbling Window, formatted as an RFC3339 string.
  final pulumi.Input<String?>? endTime,

  /// Specifies the frequency of Tumbling Window. Possible values are `Hour`, `Minute` and `Month`. Changing this forces a new resource.
  required final pulumi.Input<String> frequency,

  /// Specifies the interval of Tumbling Window. Changing this forces a new resource.
  required final pulumi.Input<int> interval,

  /// The max number for simultaneous trigger run fired by Tumbling Window. Possible values are between `1` and `50`. Defaults to `50`.
  final pulumi.Input<int?>? maxConcurrency,

  /// Specifies the name of the Data Factory Tumbling Window Trigger. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `pipeline` block as defined below.
  required final pulumi.Input<TriggerTumblingWindowPipeline> pipeline,

  /// A `retry` block as defined below.
  final pulumi.Input<TriggerTumblingWindowRetry?>? retry,

  /// Specifies the start time of Tumbling Window, formatted as an RFC3339 string. Changing this forces a new resource.
  required final pulumi.Input<String> startTime,

  /// One or more `triggerDependency` block as defined below.
  final pulumi.Input<List<TriggerTumblingWindowTriggerDependency>?>?
  triggerDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activated': ?activated,
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'delay': ?delay,
      'description': ?description,
      'endTime': ?endTime,
      'frequency': frequency,
      'interval': interval,
      'maxConcurrency': ?maxConcurrency,
      'name': ?name,
      'pipeline':
          pulumi.Input.mapInputValue<
            TriggerTumblingWindowPipeline,
            Map<String, dynamic>
          >(pipeline, (value) => value.toMap()),
      'retry':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerTumblingWindowRetry,
            Map<String, dynamic>
          >(retry, (value) => value.toMap()),
      'startTime': startTime,
      'triggerDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerTumblingWindowTriggerDependency>,
            List<Map<String, dynamic>>
          >(
            triggerDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerTumblingWindowTriggerDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activated: pulumi.decodeOptionalInput(
        map['activated'],
        pulumi.decodeBool,
      ),
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      delay: pulumi.decodeOptionalInput(map['delay'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      maxConcurrency: pulumi.decodeOptionalInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipeline: pulumi.decodeObjectInput(
        map['pipeline'],
        TriggerTumblingWindowPipeline.fromMap,
      ),
      retry: pulumi.decodeOptionalObjectInput(
        map['retry'],
        TriggerTumblingWindowRetry.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      triggerDependencies: pulumi.decodeOptionalInput(
        map['triggerDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          TriggerTumblingWindowTriggerDependency.fromMap,
        ),
      ),
    );
  }
}
