// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_custom_event_pipeline.dart';

/// {@template pulumi_datafactory_trigger_custom_event_trigger_custom_event_args_doc}
/// The set of arguments for TriggerCustomEvent.
/// {@endtemplate}
/// {@macro pulumi_datafactory_trigger_custom_event_trigger_custom_event_args_doc}
class const TriggerCustomEventArgs({
  /// Specifies if the Data Factory Custom Event Trigger is activated. Defaults to `true`.
  final pulumi.Input<bool?>? activated,

  /// A map of additional properties to associate with the Data Factory Custom Event Trigger.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Custom Event Trigger.
  final pulumi.Input<List<String>?>? annotations,

  /// The ID of Data Factory in which to associate the Trigger with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Custom Event Trigger.
  final pulumi.Input<String?>? description,

  /// The ID of Event Grid Topic in which event will be listened. Changing this forces a new resource.
  required final pulumi.Input<String> eventgridTopicId,

  /// List of events that will fire this trigger. At least one event must be specified.
  required final pulumi.Input<List<String>> events,

  /// Specifies the name of the Data Factory Custom Event Trigger. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `pipeline` blocks as defined below.
  required final pulumi.Input<List<TriggerCustomEventPipeline>> pipelines,

  /// The pattern that event subject starts with for trigger to fire.
  final pulumi.Input<String?>? subjectBeginsWith,

  /// The pattern that event subject ends with for trigger to fire.
  final pulumi.Input<String?>? subjectEndsWith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activated': ?activated,
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'eventgridTopicId': eventgridTopicId,
      'events': events,
      'name': ?name,
      'pipelines':
          pulumi.Input.mapInputValue<
            List<TriggerCustomEventPipeline>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerCustomEventPipeline,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subjectBeginsWith': ?subjectBeginsWith,
      'subjectEndsWith': ?subjectEndsWith,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eventgridTopicId: pulumi.decodeInput(
        map['eventgridTopicId'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipelines: pulumi.decodeInput(
        map['pipelines'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerCustomEventPipeline.fromMap),
      ),
      subjectBeginsWith: pulumi.decodeOptionalInput(
        map['subjectBeginsWith'],
        pulumi.decodeString,
      ),
      subjectEndsWith: pulumi.decodeOptionalInput(
        map['subjectEndsWith'],
        pulumi.decodeString,
      ),
    );
  }
}
