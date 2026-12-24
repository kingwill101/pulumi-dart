// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_client_scoped_subscription.dart';

/// {@template pulumi_servicebus_subscription_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_servicebus_subscription_subscription_args_doc}
class const SubscriptionArgs({
  /// The idle interval after which the topic is automatically deleted as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). The minimum duration is `5` minutes or `PT5M`. Defaults to `P10675199DT2H48M5.4775807S`.
  final pulumi.Input<String?>? autoDeleteOnIdle,

  /// Boolean flag which controls whether the Subscription supports batched operations.
  final pulumi.Input<bool?>? batchedOperationsEnabled,

  /// A `clientScopedSubscription` block as defined below.
  final pulumi.Input<SubscriptionClientScopedSubscription?>?
  clientScopedSubscription,

  /// whether the subscription is scoped to a client id. Defaults to `false`.
  ///
  /// &gt; **Note:** Client Scoped Subscription can only be used for JMS subscription (Java Message Service).
  final pulumi.Input<bool?>? clientScopedSubscriptionEnabled,

  /// Boolean flag which controls whether the Subscription has dead letter support on filter evaluation exceptions. Defaults to `true`.
  final pulumi.Input<bool?>? deadLetteringOnFilterEvaluationError,

  /// Boolean flag which controls whether the Subscription has dead letter support when a message expires.
  final pulumi.Input<bool?>? deadLetteringOnMessageExpiration,

  /// The Default message timespan to live as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the value used when TimeToLive is not set on a message itself. Defaults to `P10675199DT2H48M5.4775807S`.
  final pulumi.Input<String?>? defaultMessageTtl,

  /// The name of a Queue or Topic to automatically forward Dead Letter messages to.
  final pulumi.Input<String?>? forwardDeadLetteredMessagesTo,

  /// The name of a Queue or Topic to automatically forward messages to.
  final pulumi.Input<String?>? forwardTo,

  /// The lock duration for the subscription as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). Defaults to `PT1M`.
  final pulumi.Input<String?>? lockDuration,

  /// The maximum number of deliveries.
  required final pulumi.Input<int> maxDeliveryCount,

  /// Specifies the name of the ServiceBus Subscription resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Boolean flag which controls whether this Subscription supports the concept of a session. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? requiresSession,

  /// The status of the Subscription. Possible values are `Active`,`ReceiveDisabled`, or `Disabled`. Defaults to `Active`.
  final pulumi.Input<String?>? status,

  /// The ID of the ServiceBus Topic to create this Subscription in. Changing this forces a new resource to be created.
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'batchedOperationsEnabled': ?batchedOperationsEnabled,
      'clientScopedSubscription':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionClientScopedSubscription,
            Map<String, dynamic>
          >(clientScopedSubscription, (value) => value.toMap()),
      'clientScopedSubscriptionEnabled': ?clientScopedSubscriptionEnabled,
      'deadLetteringOnFilterEvaluationError':
          ?deadLetteringOnFilterEvaluationError,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTtl': ?defaultMessageTtl,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': maxDeliveryCount,
      'name': ?name,
      'requiresSession': ?requiresSession,
      'status': ?status,
      'topicId': topicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteOnIdle: pulumi.decodeOptionalInput(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
      ),
      batchedOperationsEnabled: pulumi.decodeOptionalInput(
        map['batchedOperationsEnabled'],
        pulumi.decodeBool,
      ),
      clientScopedSubscription: pulumi.decodeOptionalObjectInput(
        map['clientScopedSubscription'],
        SubscriptionClientScopedSubscription.fromMap,
      ),
      clientScopedSubscriptionEnabled: pulumi.decodeOptionalInput(
        map['clientScopedSubscriptionEnabled'],
        pulumi.decodeBool,
      ),
      deadLetteringOnFilterEvaluationError: pulumi.decodeOptionalInput(
        map['deadLetteringOnFilterEvaluationError'],
        pulumi.decodeBool,
      ),
      deadLetteringOnMessageExpiration: pulumi.decodeOptionalInput(
        map['deadLetteringOnMessageExpiration'],
        pulumi.decodeBool,
      ),
      defaultMessageTtl: pulumi.decodeOptionalInput(
        map['defaultMessageTtl'],
        pulumi.decodeString,
      ),
      forwardDeadLetteredMessagesTo: pulumi.decodeOptionalInput(
        map['forwardDeadLetteredMessagesTo'],
        pulumi.decodeString,
      ),
      forwardTo: pulumi.decodeOptionalInput(
        map['forwardTo'],
        pulumi.decodeString,
      ),
      lockDuration: pulumi.decodeOptionalInput(
        map['lockDuration'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requiresSession: pulumi.decodeOptionalInput(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
