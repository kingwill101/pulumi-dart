// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_consumer_group_name.dart';

/// {@template pulumi_iothub_iot_hub_resource_event_hub_consumer_group_args_doc}
/// The set of arguments for IotHubResourceEventHubConsumerGroup.
/// {@endtemplate}
/// {@macro pulumi_iothub_iot_hub_resource_event_hub_consumer_group_args_doc}
class const IotHubResourceEventHubConsumerGroupArgs({
  /// The name of the Event Hub-compatible endpoint in the IoT hub.
  required final pulumi.Input<String> eventHubEndpointName,

  /// The name of the consumer group to add.
  final pulumi.Input<String?>? name,

  /// The EventHub consumer group name.
  required final pulumi.Input<EventHubConsumerGroupName> properties,

  /// The name of the resource group that contains the IoT hub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the IoT hub.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubEndpointName': eventHubEndpointName,
      'name': ?name,
      'properties':
          pulumi.Input.mapInputValue<
            EventHubConsumerGroupName,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubEndpointName: pulumi.decodeInput(
        map['eventHubEndpointName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        EventHubConsumerGroupName.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
