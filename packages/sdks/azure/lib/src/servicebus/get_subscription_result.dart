// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// The idle interval after which the Subscription is automatically deleted.
  final String? autoDeleteOnIdle,

  /// Whether batched operations are enabled.
  final bool? batchedOperationsEnabled,

  /// Does the ServiceBus Subscription have dead letter support on filter evaluation exceptions?
  final bool? deadLetteringOnFilterEvaluationError,

  /// Does the Service Bus Subscription have dead letter support when a message expires?
  final bool? deadLetteringOnMessageExpiration,

  /// The Default message timespan to live. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final String? defaultMessageTtl,
  final bool? enableBatchedOperations,

  /// The name of a Queue or Topic to automatically forward Dead Letter messages to.
  final String? forwardDeadLetteredMessagesTo,

  /// The name of a ServiceBus Queue or ServiceBus Topic where messages are automatically forwarded.
  final String? forwardTo,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The lock duration for the subscription.
  final String? lockDuration,

  /// The maximum number of deliveries.
  final int? maxDeliveryCount,
  final String? name,
  final String? namespaceName,

  /// Whether this ServiceBus Subscription supports session.
  final bool? requiresSession,
  final String? resourceGroupName,
  final String? topicId,
  final String? topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'batchedOperationsEnabled': ?batchedOperationsEnabled,
      'deadLetteringOnFilterEvaluationError':
          ?deadLetteringOnFilterEvaluationError,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTtl': ?defaultMessageTtl,
      'enableBatchedOperations': ?enableBatchedOperations,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'id': ?id,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
      'name': ?name,
      'namespaceName': ?namespaceName,
      'requiresSession': ?requiresSession,
      'resourceGroupName': ?resourceGroupName,
      'topicId': ?topicId,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteOnIdle: pulumi.decodeOptional(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
      ),
      batchedOperationsEnabled: pulumi.decodeOptional(
        map['batchedOperationsEnabled'],
        pulumi.decodeBool,
      ),
      deadLetteringOnFilterEvaluationError: pulumi.decodeOptional(
        map['deadLetteringOnFilterEvaluationError'],
        pulumi.decodeBool,
      ),
      deadLetteringOnMessageExpiration: pulumi.decodeOptional(
        map['deadLetteringOnMessageExpiration'],
        pulumi.decodeBool,
      ),
      defaultMessageTtl: pulumi.decodeOptional(
        map['defaultMessageTtl'],
        pulumi.decodeString,
      ),
      enableBatchedOperations: pulumi.decodeOptional(
        map['enableBatchedOperations'],
        pulumi.decodeBool,
      ),
      forwardDeadLetteredMessagesTo: pulumi.decodeOptional(
        map['forwardDeadLetteredMessagesTo'],
        pulumi.decodeString,
      ),
      forwardTo: pulumi.decodeOptional(map['forwardTo'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lockDuration: pulumi.decodeOptional(
        map['lockDuration'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptional(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      requiresSession: pulumi.decodeOptional(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicId: pulumi.decodeOptional(map['topicId'], pulumi.decodeString),
      topicName: pulumi.decodeOptional(map['topicName'], pulumi.decodeString),
    );
  }
}
