// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_response.dart';

/// Defines the event properties.
class const DiscoveredEventResponse({
  /// Stringified JSON that contains connector-specific configuration for the event. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  final pulumi.Input<String?>? eventConfiguration,

  /// The address of the notifier of the event in the asset (e.g. URL) so that a client can access the event on the asset.
  required final pulumi.Input<String> eventNotifier,

  /// UTC timestamp indicating when the event was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn,

  /// The name of the event.
  required final pulumi.Input<String> name,

  /// Object that describes the topic information for the specific event.
  final pulumi.Input<TopicResponse?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventConfiguration': ?eventConfiguration,
      'eventNotifier': eventNotifier,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': name,
      'topic':
          ?pulumi.Input.mapOptionalInputValue<
            TopicResponse,
            Map<String, dynamic>
          >(topic, (value) => value.toMap()),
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
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      topic: pulumi.decodeOptionalObjectInput(
        map['topic'],
        TopicResponse.fromMap,
      ),
    );
  }
}
