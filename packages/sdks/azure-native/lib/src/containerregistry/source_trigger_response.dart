// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_properties_response.dart';

/// The properties of a source based trigger.
class SourceTriggerResponse {
  /// The name of the trigger.
  final pulumi.Input<String> name;

  /// The properties that describes the source(code) for the task.
  final pulumi.Input<SourcePropertiesResponse> sourceRepository;

  /// The source event corresponding to the trigger.
  final pulumi.Input<List<String>> sourceTriggerEvents;

  /// The current status of trigger.
  final pulumi.Input<String?>? status;

  /// Creates a new [SourceTriggerResponse].
  /// [name] The name of the trigger.
  /// [sourceRepository] The properties that describes the source(code) for the task.
  /// [sourceTriggerEvents] The source event corresponding to the trigger.
  /// [status] The current status of trigger.
  new({
    required this.name,
    required this.sourceRepository,
    required this.sourceTriggerEvents,
    pulumi.Input<String?>? status,
  }) : status = status ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'sourceRepository':
          pulumi.Input.mapInputValue<
            SourcePropertiesResponse,
            Map<String, dynamic>
          >(sourceRepository, (value) => value.toMap()),
      'sourceTriggerEvents': sourceTriggerEvents,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sourceRepository: pulumi.decodeObjectInput(
        map['sourceRepository'],
        SourcePropertiesResponse.fromMap,
      ),
      sourceTriggerEvents: pulumi.decodeInput(
        map['sourceTriggerEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
