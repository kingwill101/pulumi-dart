import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_events_trigger.dart';
import 'blob_trigger.dart';
import 'chaining_trigger.dart';
import 'custom_events_trigger.dart';
import 'multiple_pipeline_trigger.dart';
import 'rerun_tumbling_window_trigger.dart';
import 'schedule_trigger.dart';
import 'tumbling_window_trigger.dart';

/// {@template pulumi_datafactory_trigger_args_doc}
/// The set of arguments for Trigger.
/// {@endtemplate}
/// {@macro pulumi_datafactory_trigger_args_doc}
class const TriggerArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Properties of the trigger.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The trigger name.
  final pulumi.Input<String?>? triggerName,
}) {
  /// Typed view of [properties].
  pulumi.Output<TriggerArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<TriggerArgsPropertiesUnion>(
        properties,
        TriggerArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'triggerName': ?triggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeOptionalInput(
        map['triggerName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class TriggerArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TriggerArgsPropertiesUnion item => item,
    BlobEventsTrigger item => TriggerArgsPropertiesUnionAsBlobEventsTrigger(
      item,
    ),
    BlobTrigger item => TriggerArgsPropertiesUnionAsBlobTrigger(item),
    ChainingTrigger item => TriggerArgsPropertiesUnionAsChainingTrigger(item),
    CustomEventsTrigger item => TriggerArgsPropertiesUnionAsCustomEventsTrigger(
      item,
    ),
    MultiplePipelineTrigger item =>
      TriggerArgsPropertiesUnionAsMultiplePipelineTrigger(item),
    RerunTumblingWindowTrigger item =>
      TriggerArgsPropertiesUnionAsRerunTumblingWindowTrigger(item),
    ScheduleTrigger item => TriggerArgsPropertiesUnionAsScheduleTrigger(item),
    TumblingWindowTrigger item =>
      TriggerArgsPropertiesUnionAsTumblingWindowTrigger(item),
    Map map => pulumi.decodeObject(map, TriggerArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid TriggerArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BlobEventsTrigger' => TriggerArgsPropertiesUnionAsBlobEventsTrigger(
      BlobEventsTrigger.fromMap(map),
    ),
    'BlobTrigger' => TriggerArgsPropertiesUnionAsBlobTrigger(
      BlobTrigger.fromMap(map),
    ),
    'ChainingTrigger' => TriggerArgsPropertiesUnionAsChainingTrigger(
      ChainingTrigger.fromMap(map),
    ),
    'CustomEventsTrigger' => TriggerArgsPropertiesUnionAsCustomEventsTrigger(
      CustomEventsTrigger.fromMap(map),
    ),
    'MultiplePipelineTrigger' =>
      TriggerArgsPropertiesUnionAsMultiplePipelineTrigger(
        MultiplePipelineTrigger.fromMap(map),
      ),
    'RerunTumblingWindowTrigger' =>
      TriggerArgsPropertiesUnionAsRerunTumblingWindowTrigger(
        RerunTumblingWindowTrigger.fromMap(map),
      ),
    'ScheduleTrigger' => TriggerArgsPropertiesUnionAsScheduleTrigger(
      ScheduleTrigger.fromMap(map),
    ),
    'TumblingWindowTrigger' =>
      TriggerArgsPropertiesUnionAsTumblingWindowTrigger(
        TumblingWindowTrigger.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown TriggerArgsPropertiesUnion discriminator',
    ),
  };
}

final class const TriggerArgsPropertiesUnionAsBlobEventsTrigger(
  final BlobEventsTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'BlobEventsTrigger',
    ...value.toMap(),
  };
}

final class const TriggerArgsPropertiesUnionAsBlobTrigger(
  final BlobTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BlobTrigger', ...value.toMap()};
}

final class const TriggerArgsPropertiesUnionAsChainingTrigger(
  final ChainingTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ChainingTrigger', ...value.toMap()};
}

final class const TriggerArgsPropertiesUnionAsCustomEventsTrigger(
  final CustomEventsTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'CustomEventsTrigger',
    ...value.toMap(),
  };
}

final class const TriggerArgsPropertiesUnionAsMultiplePipelineTrigger(
  final MultiplePipelineTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MultiplePipelineTrigger',
    ...value.toMap(),
  };
}

final class const TriggerArgsPropertiesUnionAsRerunTumblingWindowTrigger(
  final RerunTumblingWindowTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RerunTumblingWindowTrigger',
    ...value.toMap(),
  };
}

final class const TriggerArgsPropertiesUnionAsScheduleTrigger(
  final ScheduleTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ScheduleTrigger', ...value.toMap()};
}

final class const TriggerArgsPropertiesUnionAsTumblingWindowTrigger(
  final TumblingWindowTrigger value,
) extends TriggerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TumblingWindowTrigger',
    ...value.toMap(),
  };
}
