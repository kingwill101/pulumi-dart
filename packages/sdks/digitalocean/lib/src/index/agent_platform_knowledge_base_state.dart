// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_knowledge_base_data_source.dart';
import 'agent_platform_knowledge_base_last_indexing_job.dart';

/// Input properties used for looking up and filtering AgentPlatformKnowledgeBase resources.
class const AgentPlatformKnowledgeBaseState({
  /// The time when the knowledge base was added to the agent.
  final pulumi.Input<String?>? addedToAgentAt,

  /// The time when the knowledge base was created.
  final pulumi.Input<String?>? createdAt,

  /// The unique identifier of the DigitalOcean OpenSearch database this knowledge base will use
  final pulumi.Input<String?>? databaseId,

  /// Data sources for the knowledge base
  final pulumi.Input<List<AgentPlatformKnowledgeBaseDataSource>?>? datasources,

  /// The unique identifier of the embedding model
  final pulumi.Input<String?>? embeddingModelUuid,

  /// Indicates whether the knowledge base is public or private.
  final pulumi.Input<bool?>? isPublic,

  /// The last indexing job for the knowledge base.
  final pulumi.Input<List<AgentPlatformKnowledgeBaseLastIndexingJob>?>?
  lastIndexingJobs,

  /// The name of the knowledge base.
  final pulumi.Input<String?>? name,

  /// The unique identifier of the project to which the knowledge base belongs.
  final pulumi.Input<String?>? projectId,
  final pulumi.Input<String?>? region,
  final pulumi.Input<List<String>?>? tags,

  /// The unique identifier of the VPC to which the knowledge base belongs.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedToAgentAt': ?addedToAgentAt,
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'datasources':
          ?pulumi.Input.mapOptionalInputValue<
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
      'embeddingModelUuid': ?embeddingModelUuid,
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
      'projectId': ?projectId,
      'region': ?region,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      datasources: pulumi.decodeOptionalInput(
        map['datasources'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseDataSource.fromMap,
        ),
      ),
      embeddingModelUuid: pulumi.decodeOptionalInput(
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
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
