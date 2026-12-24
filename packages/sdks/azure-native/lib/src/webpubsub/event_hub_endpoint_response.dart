// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Event Hub endpoint.
/// The managed identity of Web PubSub service must be enabled, and the identity should have the "Azure Event Hubs Data sender" role to access Event Hub.
class const EventHubEndpointResponse({
  /// The name of the Event Hub.
  required final pulumi.Input<String> eventHubName,

  /// The fully qualified namespace name of the Event Hub resource. For example, "example.servicebus.windows.net".
  required final pulumi.Input<String> fullyQualifiedNamespace,

  /// Expected value is 'EventHub'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubName': eventHubName,
      'fullyQualifiedNamespace': fullyQualifiedNamespace,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubName: pulumi.decodeInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      fullyQualifiedNamespace: pulumi.decodeInput(
        map['fullyQualifiedNamespace'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
