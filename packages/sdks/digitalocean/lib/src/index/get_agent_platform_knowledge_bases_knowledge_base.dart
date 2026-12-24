// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_knowledge_bases_knowledge_base_last_indexing_job.dart';

class const GetAgentPlatformKnowledgeBasesKnowledgeBase({
  /// Timestamp when the Knowledge Base was added to the Agent
  required final pulumi.Input<String> addedToAgentAt,

  /// Created At timestamp for the Knowledge Base
  required final pulumi.Input<String> createdAt,

  /// Database ID of the Knowledge Base
  required final pulumi.Input<String> databaseId,

  /// Embedding model UUID for the Knowledge Base
  required final pulumi.Input<String> embeddingModelUuid,

  /// Indicates if the Knowledge Base is public
  required final pulumi.Input<bool> isPublic,

  /// Last indexing job for the Knowledge Base
  required final pulumi.Input<
    List<GetAgentPlatformKnowledgeBasesKnowledgeBaseLastIndexingJob>
  >
  lastIndexingJobs,

  /// Name of the Knowledge Base
  required final pulumi.Input<String> name,

  /// Project ID of the Knowledge Base
  required final pulumi.Input<String> projectId,

  /// Region of the Knowledge Base
  required final pulumi.Input<String> region,

  /// List of tags
  required final pulumi.Input<List<String>> tags,

  /// Timestamp when the Knowledge Base was updated
  required final pulumi.Input<String> updatedAt,

  /// User ID of the Knowledge Base
  required final pulumi.Input<String> userId,

  /// UUID of the Knowledge Base
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedToAgentAt': addedToAgentAt,
      'createdAt': createdAt,
      'databaseId': databaseId,
      'embeddingModelUuid': embeddingModelUuid,
      'isPublic': isPublic,
      'lastIndexingJobs':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformKnowledgeBasesKnowledgeBaseLastIndexingJob>,
            List<Map<String, dynamic>>
          >(
            lastIndexingJobs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformKnowledgeBasesKnowledgeBaseLastIndexingJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'projectId': projectId,
      'region': region,
      'tags': tags,
      'updatedAt': updatedAt,
      'userId': userId,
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
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      embeddingModelUuid: pulumi.decodeInput(
        map['embeddingModelUuid'],
        pulumi.decodeString,
      ),
      isPublic: pulumi.decodeInput(map['isPublic'], pulumi.decodeBool),
      lastIndexingJobs: pulumi.decodeInput(
        map['lastIndexingJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBasesKnowledgeBaseLastIndexingJob.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
