// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_metadata_entity.dart';
import 'topics_input_config.dart';
import 'topics_related_link.dart';

/// {@template pulumi_confluent_topic_args_doc}
/// The set of arguments for Topic.
/// {@endtemplate}
/// {@macro pulumi_confluent_topic_args_doc}
class const TopicArgs({
  /// Confluent kafka or schema registry cluster id
  required final pulumi.Input<String> clusterId,

  /// Config Specification of the topic
  final pulumi.Input<TopicsRelatedLink?>? configs,

  /// Confluent environment id
  required final pulumi.Input<String> environmentId,

  /// Input Config Specification of the topic
  final pulumi.Input<List<TopicsInputConfig>?>? inputConfigs,

  /// Type of topic
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<TopicMetadataEntity?>? metadata,

  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// Partition Specification of the topic
  final pulumi.Input<TopicsRelatedLink?>? partitions,

  /// Partition count of the topic
  final pulumi.Input<String?>? partitionsCount,

  /// Partition Reassignment Specification of the topic
  final pulumi.Input<TopicsRelatedLink?>? partitionsReassignments,

  /// Replication factor of the topic
  final pulumi.Input<String?>? replicationFactor,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Topic Id returned by Confluent
  final pulumi.Input<String?>? topicId,

  /// Confluent kafka or schema registry topic name
  final pulumi.Input<String?>? topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'configs':
          ?pulumi.Input.mapOptionalInputValue<
            TopicsRelatedLink,
            Map<String, dynamic>
          >(configs, (value) => value.toMap()),
      'environmentId': environmentId,
      'inputConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicsInputConfig>,
            List<Map<String, dynamic>>
          >(
            inputConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  TopicsInputConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            TopicMetadataEntity,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'organizationName': organizationName,
      'partitions':
          ?pulumi.Input.mapOptionalInputValue<
            TopicsRelatedLink,
            Map<String, dynamic>
          >(partitions, (value) => value.toMap()),
      'partitionsCount': ?partitionsCount,
      'partitionsReassignments':
          ?pulumi.Input.mapOptionalInputValue<
            TopicsRelatedLink,
            Map<String, dynamic>
          >(partitionsReassignments, (value) => value.toMap()),
      'replicationFactor': ?replicationFactor,
      'resourceGroupName': resourceGroupName,
      'topicId': ?topicId,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      configs: pulumi.decodeOptionalObjectInput(
        map['configs'],
        TopicsRelatedLink.fromMap,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      inputConfigs: pulumi.decodeOptionalInput(
        map['inputConfigs'],
        (value) => pulumi.decodeObjectList(value, TopicsInputConfig.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        TopicMetadataEntity.fromMap,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      partitions: pulumi.decodeOptionalObjectInput(
        map['partitions'],
        TopicsRelatedLink.fromMap,
      ),
      partitionsCount: pulumi.decodeOptionalInput(
        map['partitionsCount'],
        pulumi.decodeString,
      ),
      partitionsReassignments: pulumi.decodeOptionalObjectInput(
        map['partitionsReassignments'],
        TopicsRelatedLink.fromMap,
      ),
      replicationFactor: pulumi.decodeOptionalInput(
        map['replicationFactor'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicId: pulumi.decodeOptionalInput(map['topicId'], pulumi.decodeString),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
    );
  }
}
