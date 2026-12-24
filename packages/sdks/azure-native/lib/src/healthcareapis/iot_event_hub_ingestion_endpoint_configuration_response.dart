// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Event Hub ingestion endpoint configuration
class const IotEventHubIngestionEndpointConfigurationResponse({
  /// Consumer group of the event hub to connected to.
  final pulumi.Input<String?>? consumerGroup,

  /// Event Hub name to connect to.
  final pulumi.Input<String?>? eventHubName,

  /// Fully qualified namespace of the Event Hub to connect to.
  final pulumi.Input<String?>? fullyQualifiedEventHubNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroup': ?consumerGroup,
      'eventHubName': ?eventHubName,
      'fullyQualifiedEventHubNamespace': ?fullyQualifiedEventHubNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroup: pulumi.decodeOptionalInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      eventHubName: pulumi.decodeOptionalInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      fullyQualifiedEventHubNamespace: pulumi.decodeOptionalInput(
        map['fullyQualifiedEventHubNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
