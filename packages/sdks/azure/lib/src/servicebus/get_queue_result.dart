// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getQueue.
class const GetQueueResult({
  /// The ISO 8601 timespan duration of the idle interval after which the Queue is automatically deleted, minimum of 5 minutes.
  final String? autoDeleteOnIdle,

  /// Boolean flag which controls whether server-side batched operations are enabled.
  final bool? batchedOperationsEnabled,

  /// Boolean flag which controls whether the Queue has dead letter support when a message expires.
  final bool? deadLetteringOnMessageExpiration,

  /// The ISO 8601 timespan duration of the TTL of messages sent to this queue. This is the default value used when TTL is not set on a message itself.
  final String? defaultMessageTtl,

  /// The ISO 8601 timespan duration during which duplicates can be detected.
  final String? duplicateDetectionHistoryTimeWindow,
  final bool? enableBatchedOperations,
  final bool? enableExpress,
  final bool? enablePartitioning,

  /// Boolean flag which controls whether Express Entities are enabled. An express queue holds a message in memory temporarily before writing it to persistent storage.
  final bool? expressEnabled,

  /// The name of a Queue or Topic to automatically forward dead lettered messages to.
  final String? forwardDeadLetteredMessagesTo,

  /// The name of a Queue or Topic to automatically forward messages to. Please [see the documentation](https://docs.microsoft.com/azure/service-bus-messaging/service-bus-auto-forwarding) for more information.
  final String? forwardTo,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ISO 8601 timespan duration of a peek-lock; that is, the amount of time that the message is locked for other receivers.
  final String? lockDuration,

  /// Integer value which controls when a message is automatically dead lettered.
  final int? maxDeliveryCount,

  /// Integer value which controls the size of memory allocated for the queue. For supported values see the "Queue or topic size" section of [Service Bus Quotas](https://docs.microsoft.com/azure/service-bus-messaging/service-bus-quotas).
  final int? maxSizeInMegabytes,
  final String? name,
  final String? namespaceId,
  final String? namespaceName,

  /// Boolean flag which controls whether to enable the queue to be partitioned across multiple message brokers.
  final bool? partitioningEnabled,

  /// Boolean flag which controls whether the Queue requires duplicate detection.
  final bool? requiresDuplicateDetection,

  /// Boolean flag which controls whether the Queue requires sessions. This will allow ordered handling of unbounded sequences of related messages. With sessions enabled a queue can guarantee first-in-first-out delivery of messages.
  final bool? requiresSession,
  final String? resourceGroupName,

  /// The status of the Queue. Possible values are `Active`, `Creating`, `Deleting`, `Disabled`, `ReceiveDisabled`, `Renaming`, `SendDisabled`, `Unknown`.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'batchedOperationsEnabled': ?batchedOperationsEnabled,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTtl': ?defaultMessageTtl,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'enableExpress': ?enableExpress,
      'enablePartitioning': ?enablePartitioning,
      'expressEnabled': ?expressEnabled,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'id': ?id,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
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
      autoDeleteOnIdle: pulumi.decodeOptional(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
      ),
      batchedOperationsEnabled: pulumi.decodeOptional(
        map['batchedOperationsEnabled'],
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
      duplicateDetectionHistoryTimeWindow: pulumi.decodeOptional(
        map['duplicateDetectionHistoryTimeWindow'],
        pulumi.decodeString,
      ),
      enableBatchedOperations: pulumi.decodeOptional(
        map['enableBatchedOperations'],
        pulumi.decodeBool,
      ),
      enableExpress: pulumi.decodeOptional(
        map['enableExpress'],
        pulumi.decodeBool,
      ),
      enablePartitioning: pulumi.decodeOptional(
        map['enablePartitioning'],
        pulumi.decodeBool,
      ),
      expressEnabled: pulumi.decodeOptional(
        map['expressEnabled'],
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
      maxSizeInMegabytes: pulumi.decodeOptional(
        map['maxSizeInMegabytes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partitioningEnabled: pulumi.decodeOptional(
        map['partitioningEnabled'],
        pulumi.decodeBool,
      ),
      requiresDuplicateDetection: pulumi.decodeOptional(
        map['requiresDuplicateDetection'],
        pulumi.decodeBool,
      ),
      requiresSession: pulumi.decodeOptional(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
