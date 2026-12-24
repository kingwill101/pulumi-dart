// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_knowledge_base_data_source.dart';
import 'agent_platform_knowledge_base_last_indexing_job.dart';

/// {@template pulumi_index_agent_platform_knowledge_base_agent_platform_knowledge_base_args_doc}
/// The set of arguments for AgentPlatformKnowledgeBase.
/// {@endtemplate}
/// {@macro pulumi_index_agent_platform_knowledge_base_agent_platform_knowledge_base_args_doc}
class const AgentPlatformKnowledgeBaseArgs({
  /// The time when the knowledge base was added to the agent.
  final pulumi.Input<String?>? addedToAgentAt,

  /// The unique identifier of the DigitalOcean OpenSearch database this knowledge base will use
  final pulumi.Input<String?>? databaseId,

  /// Data sources for the knowledge base
  required final pulumi.Input<List<AgentPlatformKnowledgeBaseDataSource>>
  datasources,

  /// The unique identifier of the embedding model
  required final pulumi.Input<String> embeddingModelUuid,

  /// Indicates whether the knowledge base is public or private.
  final pulumi.Input<bool?>? isPublic,

  /// The last indexing job for the knowledge base.
  final pulumi.Input<List<AgentPlatformKnowledgeBaseLastIndexingJob>?>?
  lastIndexingJobs,

  /// The name of the knowledge base.
  final pulumi.Input<String?>? name,

  /// The unique identifier of the project to which the knowledge base belongs.
  required final pulumi.Input<String> projectId,
  required final pulumi.Input<String> region,
  final pulumi.Input<List<String>?>? tags,

  /// The unique identifier of the VPC to which the knowledge base belongs.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedToAgentAt': ?addedToAgentAt,
      'databaseId': ?databaseId,
      'datasources':
          pulumi.Input.mapInputValue<
            List<AgentPlatformKnowledgeBaseDataSource>,
            List<Map<String, dynamic>>
          >(
            datasources,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformKnowledgeBaseDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'embeddingModelUuid': embeddingModelUuid,
      'isPublic': ?isPublic,
      'lastIndexingJobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformKnowledgeBaseLastIndexingJob>,
            List<Map<String, dynamic>>
          >(
            lastIndexingJobs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformKnowledgeBaseLastIndexingJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'projectId': projectId,
      'region': region,
      'tags': ?tags,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedToAgentAt: pulumi.decodeOptionalInput(
        map['addedToAgentAt'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      datasources: pulumi.decodeInput(
        map['datasources'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseDataSource.fromMap,
        ),
      ),
      embeddingModelUuid: pulumi.decodeInput(
        map['embeddingModelUuid'],
        pulumi.decodeString,
      ),
      isPublic: pulumi.decodeOptionalInput(map['isPublic'], pulumi.decodeBool),
      lastIndexingJobs: pulumi.decodeOptionalInput(
        map['lastIndexingJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseLastIndexingJob.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
