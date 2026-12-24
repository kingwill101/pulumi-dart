// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_input_iot_hub_serialization.dart';

/// {@template pulumi_streamanalytics_stream_input_iot_hub_stream_input_iot_hub_args_doc}
/// The set of arguments for StreamInputIotHub.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_stream_input_iot_hub_stream_input_iot_hub_args_doc}
class const StreamInputIotHubArgs({
  /// The IoT Hub endpoint to connect to (ie. messages/events, messages/operationsMonitoringEvents, etc.).
  required final pulumi.Input<String> endpoint,

  /// The name of an Event Hub Consumer Group that should be used to read events from the Event Hub. Specifying distinct consumer group names for multiple inputs allows each of those inputs to receive the same events from the Event Hub.
  required final pulumi.Input<String> eventhubConsumerGroupName,

  /// The name or the URI of the IoT Hub.
  required final pulumi.Input<String> iothubNamespace,

  /// The name of the Stream Input IoTHub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `serialization` block as defined below.
  required final pulumi.Input<StreamInputIotHubSerialization> serialization,

  /// The shared access policy key for the specified shared access policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sharedAccessPolicyKey,

  /// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc.
  required final pulumi.Input<String> sharedAccessPolicyName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'eventhubConsumerGroupName': eventhubConsumerGroupName,
      'iothubNamespace': iothubNamespace,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serialization':
          pulumi.Input.mapInputValue<
            StreamInputIotHubSerialization,
            Map<String, dynamic>
          >(serialization, (value) => value.toMap()),
      'sharedAccessPolicyKey': sharedAccessPolicyKey,
      'sharedAccessPolicyName': sharedAccessPolicyName,
      'streamAnalyticsJobName': streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      eventhubConsumerGroupName: pulumi.decodeInput(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      iothubNamespace: pulumi.decodeInput(
        map['iothubNamespace'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeObjectInput(
        map['serialization'],
        StreamInputIotHubSerialization.fromMap,
      ),
      sharedAccessPolicyKey: pulumi.decodeInput(
        map['sharedAccessPolicyKey'],
        pulumi.decodeString,
      ),
      sharedAccessPolicyName: pulumi.decodeInput(
        map['sharedAccessPolicyName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
    );
  }
}
