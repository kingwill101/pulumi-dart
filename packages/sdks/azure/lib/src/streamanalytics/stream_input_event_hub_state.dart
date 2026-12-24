// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_input_event_hub_serialization.dart';

/// Input properties used for looking up and filtering StreamInputEventHub resources.
class const StreamInputEventHubState({
  /// The authentication mode for the Stream Output. Possible values are `Msi` and `ConnectionString`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,

  /// The name of an Event Hub Consumer Group that should be used to read events from the Event Hub. Specifying distinct consumer group names for multiple inputs allows each of those inputs to receive the same events from the Event Hub. If not set the input will use the Event Hub's default consumer group.
  final pulumi.Input<String?>? eventhubConsumerGroupName,

  /// The name of the Event Hub.
  final pulumi.Input<String?>? eventhubName,

  /// The name of the Stream Input EventHub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The property the input Event Hub has been partitioned by.
  final pulumi.Input<String?>? partitionKey,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `serialization` block as defined below.
  final pulumi.Input<StreamInputEventHubSerialization?>? serialization,

  /// The namespace that is associated with the desired Event Hub, Service Bus Queue, Service Bus Topic, etc.
  final pulumi.Input<String?>? servicebusNamespace,

  /// The shared access policy key for the specified shared access policy.
  final pulumi.Input<String?>? sharedAccessPolicyKey,

  /// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc.
  final pulumi.Input<String?>? sharedAccessPolicyName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'eventhubConsumerGroupName': ?eventhubConsumerGroupName,
      'eventhubName': ?eventhubName,
      'name': ?name,
      'partitionKey': ?partitionKey,
      'resourceGroupName': ?resourceGroupName,
      'serialization':
          ?pulumi.Input.mapOptionalInputValue<
            StreamInputEventHubSerialization,
            Map<String, dynamic>
          >(serialization, (value) => value.toMap()),
      'servicebusNamespace': ?servicebusNamespace,
      'sharedAccessPolicyKey': ?sharedAccessPolicyKey,
      'sharedAccessPolicyName': ?sharedAccessPolicyName,
      'streamAnalyticsJobName': ?streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      eventhubConsumerGroupName: pulumi.decodeOptionalInput(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      eventhubName: pulumi.decodeOptionalInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalObjectInput(
        map['serialization'],
        StreamInputEventHubSerialization.fromMap,
      ),
      servicebusNamespace: pulumi.decodeOptionalInput(
        map['servicebusNamespace'],
        pulumi.decodeString,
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
