// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'message_count_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getQueue.
class const GetQueueResult({
  /// Last time a message was sent, or the last time there was a receive request to this queue.
  final String? accessedAt,

  /// ISO 8061 timeSpan idle interval after which the queue is automatically deleted. The minimum duration is 5 minutes.
  final String? autoDeleteOnIdle,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Message Count Details.
  final MessageCountDetailsResponse? countDetails,

  /// The exact time the message was created.
  final String? createdAt,

  /// A value that indicates whether this queue has dead letter support when a message expires.
  final bool? deadLetteringOnMessageExpiration,

  /// ISO 8601 default message timespan to live value. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final String? defaultMessageTimeToLive,

  /// ISO 8601 timeSpan structure that defines the duration of the duplicate detection history. The default value is 10 minutes.
  final String? duplicateDetectionHistoryTimeWindow,

  /// Value that indicates whether server-side batched operations are enabled.
  final bool? enableBatchedOperations,

  /// A value that indicates whether Express Entities are enabled. An express queue holds a message in memory temporarily before writing it to persistent storage.
  final bool? enableExpress,

  /// A value that indicates whether the queue is to be partitioned across multiple message brokers.
  final bool? enablePartitioning,

  /// Queue/Topic name to forward the Dead Letter message
  final String? forwardDeadLetteredMessagesTo,

  /// Queue/Topic name to forward the messages
  final String? forwardTo,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// ISO 8601 timespan duration of a peek-lock; that is, the amount of time that the message is locked for other receivers. The maximum value for LockDuration is 5 minutes; the default value is 1 minute.
  final String? lockDuration,

  /// The maximum delivery count. A message is automatically deadlettered after this number of deliveries. default value is 10.
  final int? maxDeliveryCount,

  /// Maximum size (in KB) of the message payload that can be accepted by the queue. This property is only used in Premium today and default is 1024.
  final double? maxMessageSizeInKilobytes,

  /// The maximum size of the queue in megabytes, which is the size of memory allocated for the queue. Default is 1024.
  final int? maxSizeInMegabytes,

  /// The number of messages in the queue.
  final double? messageCount,

  /// The name of the resource
  final String? name,

  /// A value indicating if this queue requires duplicate detection.
  final bool? requiresDuplicateDetection,

  /// A value that indicates whether the queue supports the concept of sessions.
  final bool? requiresSession,

  /// The size of the queue, in bytes.
  final double? sizeInBytes,

  /// Enumerates the possible values for the status of a messaging entity.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The exact time the message was updated.
  final String? updatedAt,

  /// Gets and Sets Metadata of User.
  final String? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessedAt': ?accessedAt,
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'azureApiVersion': ?azureApiVersion,
      'countDetails': ?countDetails?.toMap(),
      'createdAt': ?createdAt,
      'deadLetteringOnMessageExpiration': ?deadLetteringOnMessageExpiration,
      'defaultMessageTimeToLive': ?defaultMessageTimeToLive,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'enableExpress': ?enableExpress,
      'enablePartitioning': ?enablePartitioning,
      'forwardDeadLetteredMessagesTo': ?forwardDeadLetteredMessagesTo,
      'forwardTo': ?forwardTo,
      'id': ?id,
      'location': ?location,
      'lockDuration': ?lockDuration,
      'maxDeliveryCount': ?maxDeliveryCount,
      'maxMessageSizeInKilobytes': ?maxMessageSizeInKilobytes,
      'maxSizeInMegabytes': ?maxSizeInMegabytes,
      'messageCount': ?messageCount,
      'name': ?name,
      'requiresDuplicateDetection': ?requiresDuplicateDetection,
      'requiresSession': ?requiresSession,
      'sizeInBytes': ?sizeInBytes,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedAt': ?updatedAt,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessedAt: pulumi.decodeOptional(map['accessedAt'], pulumi.decodeString),
      autoDeleteOnIdle: pulumi.decodeOptional(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      countDetails: pulumi.decodeNullableObject(
        map['countDetails'],
        MessageCountDetailsResponse.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deadLetteringOnMessageExpiration: pulumi.decodeOptional(
        map['deadLetteringOnMessageExpiration'],
        pulumi.decodeBool,
      ),
      defaultMessageTimeToLive: pulumi.decodeOptional(
        map['defaultMessageTimeToLive'],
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
      forwardDeadLetteredMessagesTo: pulumi.decodeOptional(
        map['forwardDeadLetteredMessagesTo'],
        pulumi.decodeString,
      ),
      forwardTo: pulumi.decodeOptional(map['forwardTo'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      lockDuration: pulumi.decodeOptional(
        map['lockDuration'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptional(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      maxMessageSizeInKilobytes: pulumi.decodeOptional(
        map['maxMessageSizeInKilobytes'],
        pulumi.decodeNumber,
      ),
      maxSizeInMegabytes: pulumi.decodeOptional(
        map['maxSizeInMegabytes'],
        pulumi.decodeInt,
      ),
      messageCount: pulumi.decodeOptional(
        map['messageCount'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requiresDuplicateDetection: pulumi.decodeOptional(
        map['requiresDuplicateDetection'],
        pulumi.decodeBool,
      ),
      requiresSession: pulumi.decodeOptional(
        map['requiresSession'],
        pulumi.decodeBool,
      ),
      sizeInBytes: pulumi.decodeOptional(
        map['sizeInBytes'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userMetadata: pulumi.decodeOptional(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
