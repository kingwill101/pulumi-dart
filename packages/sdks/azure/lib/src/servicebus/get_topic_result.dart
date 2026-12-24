// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTopic.
class const GetTopicResult({
  /// The ISO 8601 timespan duration of the idle interval after which the Topic is automatically deleted, minimum of 5 minutes.
  final String? autoDeleteOnIdle,

  /// Boolean flag which controls if server-side batched operations are enabled.
  final bool? batchedOperationsEnabled,

  /// The ISO 8601 timespan duration of TTL of messages sent to this topic if no TTL value is set on the message itself.
  final String? defaultMessageTtl,

  /// The ISO 8601 timespan duration during which duplicates can be detected.
  final String? duplicateDetectionHistoryTimeWindow,
  final bool? enableBatchedOperations,
  final bool? enableExpress,
  final bool? enablePartitioning,

  /// Boolean flag which controls whether Express Entities are enabled. An express topic holds a message in memory temporarily before writing it to persistent storage.
  final bool? expressEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Integer value which controls the size of memory allocated for the topic. For supported values see the "Queue/topic size" section of [this document](https://docs.microsoft.com/azure/service-bus-messaging/service-bus-quotas).
  final int? maxSizeInMegabytes,
  final String? name,
  final String? namespaceId,
  final String? namespaceName,

  /// Boolean flag which controls whether to enable the topic to be partitioned across multiple message brokers.
  final bool? partitioningEnabled,

  /// Boolean flag which controls whether the Topic requires duplicate detection.
  final bool? requiresDuplicateDetection,
  final String? resourceGroupName,

  /// The Status of the Service Bus Topic. Acceptable values are Active or Disabled.
  final String? status,

  /// Boolean flag which controls whether the Topic supports ordering.
  final bool? supportOrdering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'batchedOperationsEnabled': ?batchedOperationsEnabled,
      'defaultMessageTtl': ?defaultMessageTtl,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'enableExpress': ?enableExpress,
      'enablePartitioning': ?enablePartitioning,
      'expressEnabled': ?expressEnabled,
      'id': ?id,
      'maxSizeInMegabytes': ?maxSizeInMegabytes,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'partitioningEnabled': ?partitioningEnabled,
      'requiresDuplicateDetection': ?requiresDuplicateDetection,
      'resourceGroupName': ?resourceGroupName,
      'status': ?status,
      'supportOrdering': ?supportOrdering,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      supportOrdering: pulumi.decodeOptional(
        map['supportOrdering'],
        pulumi.decodeBool,
      ),
    );
  }
}
