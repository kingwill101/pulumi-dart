// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_status.dart';

/// {@template pulumi_servicebus_queue_args_doc}
/// The set of arguments for Queue.
/// {@endtemplate}
/// {@macro pulumi_servicebus_queue_args_doc}
class const QueueArgs({
  /// ISO 8061 timeSpan idle interval after which the queue is automatically deleted. The minimum duration is 5 minutes.
  final pulumi.Input<String?>? autoDeleteOnIdle,

  /// A value that indicates whether this queue has dead letter support when a message expires.
  final pulumi.Input<bool?>? deadLetteringOnMessageExpiration,

  /// ISO 8601 default message timespan to live value. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final pulumi.Input<String?>? defaultMessageTimeToLive,

  /// ISO 8601 timeSpan structure that defines the duration of the duplicate detection history. The default value is 10 minutes.
  final pulumi.Input<String?>? duplicateDetectionHistoryTimeWindow,

  /// Value that indicates whether server-side batched operations are enabled.
  final pulumi.Input<bool?>? enableBatchedOperations,

  /// A value that indicates whether Express Entities are enabled. An express queue holds a message in memory temporarily before writing it to persistent storage.
  final pulumi.Input<bool?>? enableExpress,

  /// A value that indicates whether the queue is to be partitioned across multiple message brokers.
  final pulumi.Input<bool?>? enablePartitioning,

  /// Queue/Topic name to forward the Dead Letter message
  final pulumi.Input<String?>? forwardDeadLetteredMessagesTo,

  /// Queue/Topic name to forward the messages
  final pulumi.Input<String?>? forwardTo,

  /// ISO 8601 timespan duration of a peek-lock; that is, the amount of time that the message is locked for other receivers. The maximum value for LockDuration is 5 minutes; the default value is 1 minute.
  final pulumi.Input<String?>? lockDuration,

  /// The maximum delivery count. A message is automatically deadlettered after this number of deliveries. default value is 10.
  final pulumi.Input<int?>? maxDeliveryCount,

  /// Maximum size (in KB) of the message payload that can be accepted by the queue. This property is only used in Premium today and default is 1024.
  final pulumi.Input<double?>? maxMessageSizeInKilobytes,

  /// The maximum size of the queue in megabytes, which is the size of memory allocated for the queue. Default is 1024.
  final pulumi.Input<int?>? maxSizeInMegabytes,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The queue name.
  final pulumi.Input<String?>? queueName,

  /// A value indicating if this queue requires duplicate detection.
  final pulumi.Input<bool?>? requiresDuplicateDetection,

  /// A value that indicates whether the queue supports the concept of sessions.
  final pulumi.Input<bool?>? requiresSession,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Enumerates the possible values for the status of a messaging entity.
  final pulumi.Input<EntityStatus?>? status,

  /// Gets and Sets Metadata of User.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTimeToLive': ?defaultMessageTimeToLive,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'enableExpress': ?enableExpress,
      'enablePartitioning': ?enablePartitioning,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
      'maxMessageSizeInKilobytes': ?maxMessageSizeInKilobytes,
      'maxSizeInMegabytes': ?maxSizeInMegabytes,
      'namespaceName': namespaceName,
      'queueName': ?queueName,
      'requiresDuplicateDetection': ?requiresDuplicateDetection,
      'requiresSession': ?requiresSession,
      'resourceGroupName': resourceGroupName,
      'status': ?pulumi.Input.mapOptionalInputValue<EntityStatus, String>(
        status,
        (value) => value.wireValue,
      ),
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteOnIdle: pulumi.decodeOptionalInput(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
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
      enableExpress: pulumi.decodeOptionalInput(
        map['enableExpress'],
        pulumi.decodeBool,
      ),
      enablePartitioning: pulumi.decodeOptionalInput(
        map['enablePartitioning'],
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
        pulumi.decodeNumber,
      ),
      maxSizeInMegabytes: pulumi.decodeOptionalInput(
        map['maxSizeInMegabytes'],
        pulumi.decodeInt,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      requiresDuplicateDetection: pulumi.decodeOptionalInput(
        map['requiresDuplicateDetection'],
        pulumi.decodeBool,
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
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
