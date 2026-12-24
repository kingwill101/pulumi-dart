// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'topic_metadata_entity_response.dart';
import 'topics_input_config_response.dart';
import 'topics_related_link_response.dart';

/// Result data returned by getTopic.
class const GetTopicResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Config Specification of the topic
  final TopicsRelatedLinkResponse? configs,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Input Config Specification of the topic
  final List<TopicsInputConfigResponse>? inputConfigs,

  /// Type of topic
  final String? kind,

  /// Metadata of the record
  final TopicMetadataEntityResponse? metadata,

  /// The name of the resource
  final String? name,

  /// Partition Specification of the topic
  final TopicsRelatedLinkResponse? partitions,

  /// Partition count of the topic
  final String? partitionsCount,

  /// Partition Reassignment Specification of the topic
  final TopicsRelatedLinkResponse? partitionsReassignments,

  /// Replication factor of the topic
  final String? replicationFactor,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Topic Id returned by Confluent
  final String? topicId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configs': ?configs?.toMap(),
      'id': ?id,
      'inputConfigs': ?switch (inputConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TopicsInputConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'partitions': ?partitions?.toMap(),
      'partitionsCount': ?partitionsCount,
      'partitionsReassignments': ?partitionsReassignments?.toMap(),
      'replicationFactor': ?replicationFactor,
      'systemData': ?systemData?.toMap(),
      'topicId': ?topicId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configs: pulumi.decodeNullableObject(
        map['configs'],
        TopicsRelatedLinkResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inputConfigs: pulumi.decodeOptional(
        map['inputConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, TopicsInputConfigResponse.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        TopicMetadataEntityResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitions: pulumi.decodeNullableObject(
        map['partitions'],
        TopicsRelatedLinkResponse.fromMap,
      ),
      partitionsCount: pulumi.decodeOptional(
        map['partitionsCount'],
        pulumi.decodeString,
      ),
      partitionsReassignments: pulumi.decodeNullableObject(
        map['partitionsReassignments'],
        TopicsRelatedLinkResponse.fromMap,
      ),
      replicationFactor: pulumi.decodeOptional(
        map['replicationFactor'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      topicId: pulumi.decodeOptional(map['topicId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
