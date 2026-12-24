// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic.dart';

/// Defines the event properties.
class Event {
  /// Stringified JSON that contains connector-specific configuration for the event. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  final pulumi.Input<String?>? eventConfiguration;

  /// The address of the notifier of the event in the asset (e.g. URL) so that a client can access the event on the asset.
  final pulumi.Input<String> eventNotifier;

  /// The name of the event.
  final pulumi.Input<String> name;

  /// An indication of how the event should be mapped to OpenTelemetry.
  final pulumi.Input<dynamic>? observabilityMode;

  /// Object that describes the topic information for the specific event.
  final pulumi.Input<Topic?>? topic;

  /// Creates a new [Event].
  /// [eventConfiguration] Stringified JSON that contains connector-specific configuration for the event. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  /// [eventNotifier] The address of the notifier of the event in the asset (e.g. URL) so that a client can access the event on the asset.
  /// [name] The name of the event.
  /// [observabilityMode] An indication of how the event should be mapped to OpenTelemetry.
  /// [topic] Object that describes the topic information for the specific event.
  new({
    this.eventConfiguration,
    required this.eventNotifier,
    required this.name,
    pulumi.Input<dynamic>? observabilityMode,
    this.topic,
  }) : observabilityMode = observabilityMode ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventConfiguration': ?eventConfiguration,
      'eventNotifier': eventNotifier,
      'name': name,
      'observabilityMode': ?observabilityMode,
      'topic': ?pulumi.Input.mapOptionalInputValue<Topic, Map<String, dynamic>>(
        topic,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventConfiguration: pulumi.decodeOptionalInput(
        map['eventConfiguration'],
        pulumi.decodeString,
      ),
      eventNotifier: pulumi.decodeInput(
        map['eventNotifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observabilityMode: pulumi.decodeOptionalInput(
        map['observabilityMode'],
        (value) => value,
      ),
      topic: pulumi.decodeOptionalObjectInput(map['topic'], Topic.fromMap),
    );
  }
}
