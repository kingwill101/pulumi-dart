// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_input_iot_hub_serialization.dart';

/// Input properties used for looking up and filtering StreamInputIotHub resources.
class const StreamInputIotHubState({
  /// The IoT Hub endpoint to connect to (ie. messages/events, messages/operationsMonitoringEvents, etc.).
  final pulumi.Input<String?>? endpoint,

  /// The name of an Event Hub Consumer Group that should be used to read events from the Event Hub. Specifying distinct consumer group names for multiple inputs allows each of those inputs to receive the same events from the Event Hub.
  final pulumi.Input<String?>? eventhubConsumerGroupName,

  /// The name or the URI of the IoT Hub.
  final pulumi.Input<String?>? iothubNamespace,

  /// The name of the Stream Input IoTHub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `serialization` block as defined below.
  final pulumi.Input<StreamInputIotHubSerialization?>? serialization,

  /// The shared access policy key for the specified shared access policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sharedAccessPolicyKey,

  /// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc.
  final pulumi.Input<String?>? sharedAccessPolicyName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'eventhubConsumerGroupName': ?eventhubConsumerGroupName,
      'iothubNamespace': ?iothubNamespace,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'serialization':
          ?pulumi.Input.mapOptionalInputValue<
            StreamInputIotHubSerialization,
            Map<String, dynamic>
          >(serialization, (value) => value.toMap()),
      'sharedAccessPolicyKey': ?sharedAccessPolicyKey,
      'sharedAccessPolicyName': ?sharedAccessPolicyName,
      'streamAnalyticsJobName': ?streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      eventhubConsumerGroupName: pulumi.decodeOptionalInput(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      iothubNamespace: pulumi.decodeOptionalInput(
        map['iothubNamespace'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalObjectInput(
        map['serialization'],
        StreamInputIotHubSerialization.fromMap,
      ),
      sharedAccessPolicyKey: pulumi.decodeOptionalInput(
        map['sharedAccessPolicyKey'],
        pulumi.decodeString,
      ),
      sharedAccessPolicyName: pulumi.decodeOptionalInput(
        map['sharedAccessPolicyName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobName: pulumi.decodeOptionalInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
    );
  }
}
