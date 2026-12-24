// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_by_openai_api_key_agent_template_knowledge_base_last_indexing_job.dart';

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateKnowledgeBase({
  /// Timestamp when the Knowledge Base was added to the Agent
  required final pulumi.Input<String> addedToAgentAt,

  /// Created At timestamp for the Knowledge Base
  required final pulumi.Input<String> createdAt,

  /// Database ID of the Knowledge Base
  final pulumi.Input<String?>? databaseId,

  /// Embedding model UUID for the Knowledge Base
  final pulumi.Input<String?>? embeddingModelUuid,

  /// Indicates if the Knowledge Base is public
  final pulumi.Input<bool?>? isPublic,

  /// Last indexing job for the Knowledge Base
  final pulumi.Input<
    GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateKnowledgeBaseLastIndexingJob?
  >?
  lastIndexingJob,

  /// Name of the Knowledge Base
  final pulumi.Input<String?>? name,

  /// Project ID of the Knowledge Base
  final pulumi.Input<String?>? projectId,

  /// Region of the Knowledge Base
  final pulumi.Input<String?>? region,

  /// List of tags
  final pulumi.Input<List<String>?>? tags,

  /// Timestamp when the Knowledge Base was updated
  required final pulumi.Input<String> updatedAt,

  /// User ID of the Knowledge Base
  final pulumi.Input<String?>? userId,

  /// UUID of the Knowledge Base
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedToAgentAt': addedToAgentAt,
      'createdAt': createdAt,
      'databaseId': ?databaseId,
      'embeddingModelUuid': ?embeddingModelUuid,
      'isPublic': ?isPublic,
      'lastIndexingJob':
          ?pulumi.Input.mapOptionalInputValue<
            GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateKnowledgeBaseLastIndexingJob,
            Map<String, dynamic>
          >(lastIndexingJob, (value) => value.toMap()),
      'name': ?name,
      'projectId': ?projectId,
      'region': ?region,
      'tags': ?tags,
      'updatedAt': updatedAt,
      'userId': ?userId,
      'uuid': uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedToAgentAt: pulumi.decodeInput(
        map['addedToAgentAt'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      embeddingModelUuid: pulumi.decodeOptionalInput(
        map['embeddingModelUuid'],
        pulumi.decodeString,
      ),
      isPublic: pulumi.decodeOptionalInput(map['isPublic'], pulumi.decodeBool),
      lastIndexingJob: pulumi.decodeOptionalObjectInput(
        map['lastIndexingJob'],
        GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateKnowledgeBaseLastIndexingJob
            .fromMap,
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
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
