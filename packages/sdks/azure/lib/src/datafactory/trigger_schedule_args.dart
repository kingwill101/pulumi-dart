// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_schedule_pipeline.dart';
import 'trigger_schedule_schedule.dart';

/// {@template pulumi_datafactory_trigger_schedule_trigger_schedule_args_doc}
/// The set of arguments for TriggerSchedule.
/// {@endtemplate}
/// {@macro pulumi_datafactory_trigger_schedule_trigger_schedule_args_doc}
class const TriggerScheduleArgs({
  /// Specifies if the Data Factory Schedule Trigger is activated. Defaults to `true`.
  final pulumi.Input<bool?>? activated,

  /// List of tags that can be used for describing the Data Factory Schedule Trigger.
  final pulumi.Input<List<String>?>? annotations,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The Schedule Trigger's description.
  final pulumi.Input<String?>? description,

  /// The time the Schedule Trigger should end. The time will be represented in UTC.
  final pulumi.Input<String?>? endTime,

  /// The trigger frequency. Valid values include `Minute`, `Hour`, `Day`, `Week`, `Month`. Defaults to `Minute`.
  final pulumi.Input<String?>? frequency,

  /// The interval for how often the trigger occurs. This defaults to `1`.
  final pulumi.Input<int?>? interval,

  /// Specifies the name of the Data Factory Schedule Trigger. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// The Data Factory Pipeline name that the trigger will act on.
  final pulumi.Input<String?>? pipelineName,

  /// The pipeline parameters that the trigger will act upon.
  final pulumi.Input<Map<String, String>?>? pipelineParameters,

  /// A `pipeline` block as defined below.
  final pulumi.Input<List<TriggerSchedulePipeline>?>? pipelines,

  /// A `schedule` block as defined below, which further specifies the recurrence schedule for the trigger. A schedule is capable of limiting or increasing the number of trigger executions specified by the `frequency` and `interval` properties.
  final pulumi.Input<TriggerScheduleSchedule?>? schedule,

  /// The time the Schedule Trigger will start. This defaults to the current time. The time will be represented in UTC.
  final pulumi.Input<String?>? startTime,

  /// The timezone of the start/end time.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activated': ?activated,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'endTime': ?endTime,
      'frequency': ?frequency,
      'interval': ?interval,
      'name': ?name,
      'pipelineName': ?pipelineName,
      'pipelineParameters': ?pipelineParameters,
      'pipelines':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerSchedulePipeline>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerSchedulePipeline,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerScheduleSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activated: pulumi.decodeOptionalInput(
        map['activated'],
        pulumi.decodeBool,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipelineName: pulumi.decodeOptionalInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      pipelineParameters: pulumi.decodeOptionalInput(
        map['pipelineParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pipelines: pulumi.decodeOptionalInput(
        map['pipelines'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerSchedulePipeline.fromMap),
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        TriggerScheduleSchedule.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
