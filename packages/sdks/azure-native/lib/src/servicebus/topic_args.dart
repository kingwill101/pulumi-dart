// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_status.dart';

/// {@template pulumi_servicebus_topic_args_doc}
/// The set of arguments for Topic.
/// {@endtemplate}
/// {@macro pulumi_servicebus_topic_args_doc}
class const TopicArgs({
  /// ISO 8601 timespan idle interval after which the topic is automatically deleted. The minimum duration is 5 minutes.
  final pulumi.Input<String?>? autoDeleteOnIdle,

  /// ISO 8601 Default message timespan to live value. This is the duration after which the message expires, starting from when the message is sent to Service Bus. This is the default value used when TimeToLive is not set on a message itself.
  final pulumi.Input<String?>? defaultMessageTimeToLive,

  /// ISO8601 timespan structure that defines the duration of the duplicate detection history. The default value is 10 minutes.
  final pulumi.Input<String?>? duplicateDetectionHistoryTimeWindow,

  /// Value that indicates whether server-side batched operations are enabled.
  final pulumi.Input<bool?>? enableBatchedOperations,

  /// Value that indicates whether Express Entities are enabled. An express topic holds a message in memory temporarily before writing it to persistent storage.
  final pulumi.Input<bool?>? enableExpress,

  /// Value that indicates whether the topic to be partitioned across multiple message brokers is enabled.
  final pulumi.Input<bool?>? enablePartitioning,

  /// Maximum size (in KB) of the message payload that can be accepted by the topic. This property is only used in Premium today and default is 1024.
  final pulumi.Input<double?>? maxMessageSizeInKilobytes,

  /// Maximum size of the topic in megabytes, which is the size of the memory allocated for the topic. Default is 1024.
  final pulumi.Input<int?>? maxSizeInMegabytes,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// Value indicating if this topic requires duplicate detection.
  final pulumi.Input<bool?>? requiresDuplicateDetection,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Enumerates the possible values for the status of a messaging entity.
  final pulumi.Input<EntityStatus?>? status,

  /// Value that indicates whether the topic supports ordering.
  final pulumi.Input<bool?>? supportOrdering,

  /// The topic name.
  final pulumi.Input<String?>? topicName,

  /// Gets and Sets Metadata of User.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteOnIdle': ?autoDeleteOnIdle,
      'defaultMessageTimeToLive': ?defaultMessageTimeToLive,
      'duplicateDetectionHistoryTimeWindow':
          ?duplicateDetectionHistoryTimeWindow,
      'enableBatchedOperations': ?enableBatchedOperations,
      'enableExpress': ?enableExpress,
      'enablePartitioning': ?enablePartitioning,
      'maxMessageSizeInKilobytes': ?maxMessageSizeInKilobytes,
      'maxSizeInMegabytes': ?maxSizeInMegabytes,
      'namespaceName': namespaceName,
      'requiresDuplicateDetection': ?requiresDuplicateDetection,
      'resourceGroupName': resourceGroupName,
      'status': ?pulumi.Input.mapOptionalInputValue<EntityStatus, String>(
        status,
        (value) => value.wireValue,
      ),
      'supportOrdering': ?supportOrdering,
      'topicName': ?topicName,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteOnIdle: pulumi.decodeOptionalInput(
        map['autoDeleteOnIdle'],
        pulumi.decodeString,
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
      requiresDuplicateDetection: pulumi.decodeOptionalInput(
        map['requiresDuplicateDetection'],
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
      supportOrdering: pulumi.decodeOptionalInput(
        map['supportOrdering'],
        pulumi.decodeBool,
      ),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
