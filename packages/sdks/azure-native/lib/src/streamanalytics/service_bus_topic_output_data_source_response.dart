// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a Service Bus Topic output data source.
class const ServiceBusTopicOutputDataSourceResponse({
  /// Authentication Mode.
  final pulumi.Input<String?>? authenticationMode,

  /// A string array of the names of output columns to be attached to Service Bus messages as custom properties.
  final pulumi.Input<List<String>?>? propertyColumns,

  /// The namespace that is associated with the desired Event Hub, Service Bus Queue, Service Bus Topic, etc. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? serviceBusNamespace,

  /// The shared access policy key for the specified shared access policy. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? sharedAccessPolicyKey,

  /// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? sharedAccessPolicyName,

  /// The system properties associated with the Service Bus Topic Output. The following system properties are supported: ReplyToSessionId, ContentType, To, Subject, CorrelationId, TimeToLive, PartitionKey, SessionId, ScheduledEnqueueTime, MessageId, ReplyTo, Label, ScheduledEnqueueTimeUtc.
  final pulumi.Input<Map<String, String>?>? systemPropertyColumns,

  /// The name of the Service Bus Topic. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? topicName,

  /// Indicates the type of data source output will be written to. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Microsoft.ServiceBus/Topic'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'propertyColumns': ?propertyColumns,
      'serviceBusNamespace': ?serviceBusNamespace,
      'sharedAccessPolicyKey': ?sharedAccessPolicyKey,
      'sharedAccessPolicyName': ?sharedAccessPolicyName,
      'systemPropertyColumns': ?systemPropertyColumns,
      'topicName': ?topicName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      propertyColumns: pulumi.decodeOptionalInput(
        map['propertyColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceBusNamespace: pulumi.decodeOptionalInput(
        map['serviceBusNamespace'],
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
      systemPropertyColumns: pulumi.decodeOptionalInput(
        map['systemPropertyColumns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
