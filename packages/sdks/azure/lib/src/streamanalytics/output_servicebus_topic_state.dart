// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'output_servicebus_topic_serialization.dart';

/// Input properties used for looking up and filtering OutputServicebusTopic resources.
class const OutputServicebusTopicState({
  /// The authentication mode for the Stream Output. Possible values are `Msi` and `ConnectionString`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,

  /// The name of the Stream Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of property columns to add to the Service Bus Topic output.
  final pulumi.Input<List<String>?>? propertyColumns,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `serialization` block as defined below.
  final pulumi.Input<OutputServicebusTopicSerialization?>? serialization,

  /// The namespace that is associated with the desired Event Hub, Service Bus Topic, Service Bus Topic, etc.
  final pulumi.Input<String?>? servicebusNamespace,

  /// The shared access policy key for the specified shared access policy. Required if `authenticationMode` is `ConnectionString`.
  final pulumi.Input<String?>? sharedAccessPolicyKey,

  /// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc. Required if `authenticationMode` is `ConnectionString`.
  final pulumi.Input<String?>? sharedAccessPolicyName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? streamAnalyticsJobName,

  /// A key-value pair of system property columns that will be attached to the outgoing messages for the Service Bus Topic Output.
  ///
  /// &gt; **Note:** The acceptable keys are `ContentType`, `CorrelationId`, `Label`, `MessageId`, `PartitionKey`, `ReplyTo`, `ReplyToSessionId`, `ScheduledEnqueueTimeUtc`, `SessionId`, `TimeToLive` and `To`.
  final pulumi.Input<Map<String, String>?>? systemPropertyColumns,

  /// The name of the Service Bus Topic.
  final pulumi.Input<String?>? topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'name': ?name,
      'propertyColumns': ?propertyColumns,
      'resourceGroupName': ?resourceGroupName,
      'serialization':
          ?pulumi.Input.mapOptionalInputValue<
            OutputServicebusTopicSerialization,
            Map<String, dynamic>
          >(serialization, (value) => value.toMap()),
      'servicebusNamespace': ?servicebusNamespace,
      'sharedAccessPolicyKey': ?sharedAccessPolicyKey,
      'sharedAccessPolicyName': ?sharedAccessPolicyName,
      'streamAnalyticsJobName': ?streamAnalyticsJobName,
      'systemPropertyColumns': ?systemPropertyColumns,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      propertyColumns: pulumi.decodeOptionalInput(
        map['propertyColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalObjectInput(
        map['serialization'],
        OutputServicebusTopicSerialization.fromMap,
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
      systemPropertyColumns: pulumi.decodeOptionalInput(
        map['systemPropertyColumns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
    );
  }
}
