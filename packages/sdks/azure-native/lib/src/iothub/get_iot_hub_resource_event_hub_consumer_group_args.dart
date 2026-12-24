// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iothub_get_iot_hub_resource_event_hub_consumer_group_args_doc}
/// Arguments for getIotHubResourceEventHubConsumerGroup.
/// {@endtemplate}
/// {@macro pulumi_iothub_get_iot_hub_resource_event_hub_consumer_group_args_doc}
class const GetIotHubResourceEventHubConsumerGroupArgs({
  /// The name of the Event Hub-compatible endpoint in the IoT hub.
  required final pulumi.Input<String> eventHubEndpointName,

  /// The name of the consumer group to retrieve.
  required final pulumi.Input<String> name,

  /// The name of the resource group that contains the IoT hub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the IoT hub.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubEndpointName': eventHubEndpointName,
      'name': name,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
