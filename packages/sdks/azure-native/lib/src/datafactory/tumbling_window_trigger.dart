import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_policy.dart';
import 'self_dependency_tumbling_window_trigger_reference.dart';
import 'trigger_dependency_reference.dart';
import 'trigger_pipeline_reference.dart';
import 'tumbling_window_trigger_dependency_reference.dart';

/// Trigger that schedules pipeline runs for all fixed time interval windows from a start time without gaps and also supports backfill scenarios (when start time is in the past).
class const TumblingWindowTrigger({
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
  required final pulumi.Input<dynamic> frequency,

  /// The interval of the time windows. The minimum interval allowed is 15 Minutes.
  required final pulumi.Input<int> interval,

  /// The max number of parallel time windows (ready for execution) for which a new run is triggered.
  required final pulumi.Input<int> maxConcurrency,

  /// Pipeline for which runs are created when an event is fired for trigger window that is ready.
  required final pulumi.Input<TriggerPipelineReference> pipeline,

  /// Retry policy that will be applied for failed pipeline runs.
  final pulumi.Input<RetryPolicy?>? retryPolicy,

  /// The start time for the time period for the trigger during which events are fired for windows that are ready. Only UTC time is currently supported.
  required final pulumi.Input<String> startTime,

  /// Trigger type.
  /// Expected value is 'TumblingWindowTrigger'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [dependsOn].
  pulumi.Output<List<TumblingWindowTriggerDependsOnUnion>?>?
  get dependsOnValue =>
      dependsOn?.toOutput().apply<List<TumblingWindowTriggerDependsOnUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<TumblingWindowTriggerDependsOnUnion>>(
              value,
              (items) => pulumi.decodeList<TumblingWindowTriggerDependsOnUnion>(
                items,
                TumblingWindowTriggerDependsOnUnion.fromValue,
              ),
            ),
      );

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
            TriggerPipelineReference,
            Map<String, dynamic>
          >(pipeline, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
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
      frequency: pulumi.decodeInput(map['frequency'], (value) => value),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      maxConcurrency: pulumi.decodeInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      pipeline: pulumi.decodeObjectInput(
        map['pipeline'],
        TriggerPipelineReference.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicy.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class TumblingWindowTriggerDependsOnUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TumblingWindowTriggerDependsOnUnion item => item,
    SelfDependencyTumblingWindowTriggerReference item =>
      TumblingWindowTriggerDependsOnUnionAsSelfDependencyTumblingWindowTriggerReference(
        item,
      ),
    TriggerDependencyReference item =>
      TumblingWindowTriggerDependsOnUnionAsTriggerDependencyReference(item),
    TumblingWindowTriggerDependencyReference item =>
      TumblingWindowTriggerDependsOnUnionAsTumblingWindowTriggerDependencyReference(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      TumblingWindowTriggerDependsOnUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid TumblingWindowTriggerDependsOnUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'SelfDependencyTumblingWindowTriggerReference' =>
      TumblingWindowTriggerDependsOnUnionAsSelfDependencyTumblingWindowTriggerReference(
        SelfDependencyTumblingWindowTriggerReference.fromMap(map),
      ),
    'TriggerDependencyReference' =>
      TumblingWindowTriggerDependsOnUnionAsTriggerDependencyReference(
        TriggerDependencyReference.fromMap(map),
      ),
    'TumblingWindowTriggerDependencyReference' =>
      TumblingWindowTriggerDependsOnUnionAsTumblingWindowTriggerDependencyReference(
        TumblingWindowTriggerDependencyReference.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown TumblingWindowTriggerDependsOnUnion discriminator',
    ),
  };
}

final class const TumblingWindowTriggerDependsOnUnionAsSelfDependencyTumblingWindowTriggerReference(
  final SelfDependencyTumblingWindowTriggerReference value,
) extends TumblingWindowTriggerDependsOnUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfDependencyTumblingWindowTriggerReference',
    ...value.toMap(),
  };
}

final class const TumblingWindowTriggerDependsOnUnionAsTriggerDependencyReference(
  final TriggerDependencyReference value,
) extends TumblingWindowTriggerDependsOnUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TriggerDependencyReference',
    ...value.toMap(),
  };
}

final class const TumblingWindowTriggerDependsOnUnionAsTumblingWindowTriggerDependencyReference(
  final TumblingWindowTriggerDependencyReference value,
) extends TumblingWindowTriggerDependsOnUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TumblingWindowTriggerDependencyReference',
    ...value.toMap(),
  };
}
