// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Queue resources.
class const QueueState({
  /// The ISO 8601 timespan duration of the idle interval after which the Queue is automatically deleted, minimum of 5 minutes.
  final pulumi.Input<String?>? autoDeleteOnIdle,

  /// Boolean flag which controls whether server-side batched operations are enabled. Defaults to `true`.
  final pulumi.Input<bool?>? batchedOperationsEnabled,

  /// Boolean flag which controls whether the Queue has dead letter support when a message expires. Defaults to `false`.
  final pulumi.Input<bool?>? deadLetteringOnMessageExpiration,

  /// The ISO 8601 timespan duration of the TTL of messages sent to this queue. This is the default value used when TTL is not set on message itself.
  final pulumi.Input<String?>? defaultMessageTtl,

  /// The ISO 8601 timespan duration during which duplicates can be detected. Defaults to `PT10M` (10 Minutes).
  final pulumi.Input<String?>? duplicateDetectionHistoryTimeWindow,

  /// Boolean flag which controls whether Express Entities are enabled. An express queue holds a message in memory temporarily before writing it to persistent storage. Defaults to `false` for Basic and Standard. For Premium, it MUST be set to `false`.
  ///
  /// &gt; **Note:** Service Bus Premium namespaces do not support Express Entities, so `expressEnabled` MUST be set to `false`.
  final pulumi.Input<bool?>? expressEnabled,

  /// The name of a Queue or Topic to automatically forward dead lettered messages to.
  final pulumi.Input<String?>? forwardDeadLetteredMessagesTo,

  /// The name of a Queue or Topic to automatically forward messages to. Please [see the documentation](https://docs.microsoft.com/azure/service-bus-messaging/service-bus-auto-forwarding) for more information.
  final pulumi.Input<String?>? forwardTo,

  /// The ISO 8601 timespan duration of a peek-lock; that is, the amount of time that the message is locked for other receivers. Maximum value is 5 minutes. Defaults to `PT1M` (1 Minute).
  final pulumi.Input<String?>? lockDuration,

  /// Integer value which controls when a message is automatically dead lettered. Defaults to `10`.
  final pulumi.Input<int?>? maxDeliveryCount,

  /// Integer value which controls the maximum size of a message allowed on the queue for Premium SKU. For supported values see the "Large messages support" section of [this document](https://docs.microsoft.com/azure/service-bus-messaging/service-bus-premium-messaging#large-messages-support-preview).
  final pulumi.Input<int?>? maxMessageSizeInKilobytes,

  /// Integer value which controls the size of memory allocated for the queue. For supported values see the "Queue or topic size" section of [Service Bus Quotas](https://docs.microsoft.com/azure/service-bus-messaging/service-bus-quotas).
  final pulumi.Input<int?>? maxSizeInMegabytes,

  /// Specifies the name of the ServiceBus Queue resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the ServiceBus Namespace to create this queue in. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? namespaceId,
  final pulumi.Input<String?>? namespaceName,

  /// Boolean flag which controls whether to enable the queue to be partitioned across multiple message brokers. Changing this forces a new resource to be created. Defaults to `false` for Basic and Standard.
  ///
  /// &gt; **Note:** Partitioning is available at entity creation for all queues and topics in Basic or Standard SKUs. For premium namespace, partitioning is available at namespace creation, and all queues and topics in the partitioned namespace will be partitioned, for the premium namespace that has `premiumMessagingPartitions` sets to `1`, the namespace is not partitioned.
  final pulumi.Input<bool?>? partitioningEnabled,

  /// Boolean flag which controls whether the Queue requires duplicate detection. Changing this forces a new resource to be created. Defaults to `false`.
  final pulumi.Input<bool?>? requiresDuplicateDetection,

  /// Boolean flag which controls whether the Queue requires sessions. This will allow ordered handling of unbounded sequences of related messages. With sessions enabled a queue can guarantee first-in-first-out delivery of messages. Changing this forces a new resource to be created. Defaults to `false`.
  final pulumi.Input<bool?>? requiresSession,
  final pulumi.Input<String?>? resourceGroupName,

  /// The status of the Queue. Possible values are `Active`, `Creating`, `Deleting`, `Disabled`, `ReceiveDisabled`, `Renaming`, `SendDisabled`, `Unknown`. Note that `Restoring` is not accepted. Defaults to `Active`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'batchedOperationsEnabled': ?batchedOperationsEnabled,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTtl': ?defaultMessageTtl,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'expressEnabled': ?expressEnabled,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
      'maxMessageSizeInKilobytes': ?maxMessageSizeInKilobytes,
      'maxSizeInMegabytes': ?maxSizeInMegabytes,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'partitioningEnabled': ?partitioningEnabled,
      'requiresDuplicateDetection': ?requiresDuplicateDetection,
      'requiresSession': ?requiresSession,
      'resourceGroupName': ?resourceGroupName,
      'status': ?status,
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
      deadLetteringOnMessageExpiration: pulumi.decodeOptionalInput(
        map['deadLetteringOnMessageExpiration'],
        pulumi.decodeBool,
      ),
      defaultMessageTtl: pulumi.decodeOptionalInput(
        map['defaultMessageTtl'],
        pulumi.decodeString,
      ),
      duplicateDetectionHistoryTimeWindow: pulumi.decodeOptionalInput(
        map['duplicateDetectionHistoryTimeWindow'],
        pulumi.decodeString,
      ),
      expressEnabled: pulumi.decodeOptionalInput(
        map['expressEnabled'],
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
      lockDuration: pulumi.decodeOptionalInput(
        map['lockDuration'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptionalInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      maxMessageSizeInKilobytes: pulumi.decodeOptionalInput(
        map['maxMessageSizeInKilobytes'],
        pulumi.decodeInt,
      ),
      maxSizeInMegabytes: pulumi.decodeOptionalInput(
        map['maxSizeInMegabytes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partitioningEnabled: pulumi.decodeOptionalInput(
        map['partitioningEnabled'],
        pulumi.decodeBool,
      ),
      requiresDuplicateDetection: pulumi.decodeOptionalInput(
        map['requiresDuplicateDetection'],
        pulumi.decodeBool,
      ),
      requiresSession: pulumi.decodeOptionalInput(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
