// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_status.dart';
import 'sbclient_affine_properties.dart';

/// {@template pulumi_servicebus_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_servicebus_subscription_args_doc}
class const SubscriptionArgs({
  /// ISO 8061 timeSpan idle interval after which the topic is automatically deleted. The minimum duration is 5 minutes.
  final pulumi.Input<String?>? autoDeleteOnIdle,

  /// Properties specific to client affine subscriptions.
  final pulumi.Input<SBClientAffineProperties?>? clientAffineProperties,

  /// Value that indicates whether a subscription has dead letter support on filter evaluation exceptions.
  final pulumi.Input<bool?>? deadLetteringOnFilterEvaluationExceptions,

  /// Value that indicates whether a subscription has dead letter support when a message expires.
  final pulumi.Input<bool?>? deadLetteringOnMessageExpiration,

  /// ISO 8061 Default message timespan to live value. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final pulumi.Input<String?>? defaultMessageTimeToLive,

  /// ISO 8601 timeSpan structure that defines the duration of the duplicate detection history. The default value is 10 minutes.
  final pulumi.Input<String?>? duplicateDetectionHistoryTimeWindow,

  /// Value that indicates whether server-side batched operations are enabled.
  final pulumi.Input<bool?>? enableBatchedOperations,

  /// Queue/Topic name to forward the Dead Letter message
  final pulumi.Input<String?>? forwardDeadLetteredMessagesTo,

  /// Queue/Topic name to forward the messages
  final pulumi.Input<String?>? forwardTo,

  /// Value that indicates whether the subscription has an affinity to the client id.
  final pulumi.Input<bool?>? isClientAffine,

  /// ISO 8061 lock duration timespan for the subscription. The default value is 1 minute.
  final pulumi.Input<String?>? lockDuration,

  /// Number of maximum deliveries.
  final pulumi.Input<int?>? maxDeliveryCount,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// Value indicating if a subscription supports the concept of sessions.
  final pulumi.Input<bool?>? requiresSession,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Enumerates the possible values for the status of a messaging entity.
  final pulumi.Input<EntityStatus?>? status,

  /// The subscription name.
  final pulumi.Input<String?>? subscriptionName,

  /// The topic name.
  required final pulumi.Input<String> topicName,

  /// Gets and Sets Metadata of User.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'clientAffineProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SBClientAffineProperties,
            Map<String, dynamic>
          >(clientAffineProperties, (value) => value.toMap()),
      'deadLetteringOnFilterEvaluationExceptions':
          ?deadLetteringOnFilterEvaluationExceptions,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTimeToLive': ?defaultMessageTimeToLive,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'isClientAffine': ?isClientAffine,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
      'namespaceName': namespaceName,
      'requiresSession': ?requiresSession,
      'resourceGroupName': resourceGroupName,
      'status': ?pulumi.Input.mapOptionalInputValue<EntityStatus, String>(
        status,
        (value) => value.wireValue,
      ),
      'subscriptionName': ?subscriptionName,
      'topicName': topicName,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteOnIdle: pulumi.decodeOptionalInput(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
      ),
      clientAffineProperties: pulumi.decodeOptionalObjectInput(
        map['clientAffineProperties'],
        SBClientAffineProperties.fromMap,
      ),
      deadLetteringOnFilterEvaluationExceptions: pulumi.decodeOptionalInput(
        map['deadLetteringOnFilterEvaluationExceptions'],
        pulumi.decodeBool,
      ),
      deadLetteringOnMessageExpiration: pulumi.decodeOptionalInput(
        map['deadLetteringOnMessageExpiration'],
        pulumi.decodeBool,
      ),
      defaultMessageTimeToLive: pulumi.decodeOptionalInput(
        map['defaultMessageTimeToLive'],
        pulumi.decodeString,
      ),
      duplicateDetectionHistoryTimeWindow: pulumi.decodeOptionalInput(
        map['duplicateDetectionHistoryTimeWindow'],
        pulumi.decodeString,
      ),
      enableBatchedOperations: pulumi.decodeOptionalInput(
        map['enableBatchedOperations'],
        pulumi.decodeBool,
      ),
      forwardDeadLetteredMessagesTo: pulumi.decodeOptionalInput(
        map['forwardDeadLetteredMessagesTo'],
        pulumi.decodeString,
      ),
      forwardTo: pulumi.decodeOptionalInput(
        map['forwardTo'],
        pulumi.decodeString,
      ),
      isClientAffine: pulumi.decodeOptionalInput(
        map['isClientAffine'],
        pulumi.decodeBool,
      ),
      lockDuration: pulumi.decodeOptionalInput(
        map['lockDuration'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptionalInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      requiresSession: pulumi.decodeOptionalInput(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeEnumOptionalInput(
        map['status'],
        EntityStatus.fromValue,
      ),
      subscriptionName: pulumi.decodeOptionalInput(
        map['subscriptionName'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
