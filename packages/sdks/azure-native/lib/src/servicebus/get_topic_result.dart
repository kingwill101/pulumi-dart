// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'message_count_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTopic.
class const GetTopicResult({
  /// Last time the message was sent, or a request was received, for this topic.
  final String? accessedAt,

  /// ISO 8601 timespan idle interval after which the topic is automatically deleted. The minimum duration is 5 minutes.
  final String? autoDeleteOnIdle,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Message count details
  final MessageCountDetailsResponse? countDetails,

  /// Exact time the message was created.
  final String? createdAt,

  /// ISO 8601 Default message timespan to live value. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final String? defaultMessageTimeToLive,

  /// ISO8601 timespan structure that defines the duration of the duplicate detection history. The default value is 10 minutes.
  final String? duplicateDetectionHistoryTimeWindow,

  /// Value that indicates whether server-side batched operations are enabled.
  final bool? enableBatchedOperations,

  /// Value that indicates whether Express Entities are enabled. An express topic holds a message in memory temporarily before writing it to persistent storage.
  final bool? enableExpress,

  /// Value that indicates whether the topic to be partitioned across multiple message brokers is enabled.
  final bool? enablePartitioning,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Maximum size (in KB) of the message payload that can be accepted by the topic. This property is only used in Premium today and default is 1024.
  final double? maxMessageSizeInKilobytes,

  /// Maximum size of the topic in megabytes, which is the size of the memory allocated for the topic. Default is 1024.
  final int? maxSizeInMegabytes,

  /// The name of the resource
  final String? name,

  /// Value indicating if this topic requires duplicate detection.
  final bool? requiresDuplicateDetection,

  /// Size of the topic, in bytes.
  final double? sizeInBytes,

  /// Enumerates the possible values for the status of a messaging entity.
  final String? status,

  /// Number of subscriptions.
  final int? subscriptionCount,

  /// Value that indicates whether the topic supports ordering.
  final bool? supportOrdering,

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
      'defaultMessageTimeToLive': ?defaultMessageTimeToLive,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'enableExpress': ?enableExpress,
      'enablePartitioning': ?enablePartitioning,
      'id': ?id,
      'location': ?location,
      'maxMessageSizeInKilobytes': ?maxMessageSizeInKilobytes,
      'maxSizeInMegabytes': ?maxSizeInMegabytes,
      'name': ?name,
      'requiresDuplicateDetection': ?requiresDuplicateDetection,
      'sizeInBytes': ?sizeInBytes,
      'status': ?status,
      'subscriptionCount': ?subscriptionCount,
      'supportOrdering': ?supportOrdering,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxMessageSizeInKilobytes: pulumi.decodeOptional(
        map['maxMessageSizeInKilobytes'],
        pulumi.decodeNumber,
      ),
      maxSizeInMegabytes: pulumi.decodeOptional(
        map['maxSizeInMegabytes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requiresDuplicateDetection: pulumi.decodeOptional(
        map['requiresDuplicateDetection'],
        pulumi.decodeBool,
      ),
      sizeInBytes: pulumi.decodeOptional(
        map['sizeInBytes'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subscriptionCount: pulumi.decodeOptional(
        map['subscriptionCount'],
        pulumi.decodeInt,
      ),
      supportOrdering: pulumi.decodeOptional(
        map['supportOrdering'],
        pulumi.decodeBool,
      ),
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
