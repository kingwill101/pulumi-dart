// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_knowledge_base_last_indexing_job.dart';

/// Result data returned by getAgentPlatformKnowledgeBase.
class const GetAgentPlatformKnowledgeBaseResult({
  final String? addedToAgentAt,
  final String? createdAt,
  final String? databaseId,
  final String? embeddingModelUuid,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? isPublic,
  final List<GetAgentPlatformKnowledgeBaseLastIndexingJob>? lastIndexingJobs,
  final String? name,
  final String? projectId,
  final String? region,
  final List<String>? tags,
  final String? updatedAt,
  final String? userId,
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedToAgentAt': ?addedToAgentAt,
      'createdAt': ?createdAt,
      'databaseId': ?databaseId,
      'embeddingModelUuid': ?embeddingModelUuid,
      'id': ?id,
      'isPublic': ?isPublic,
      'lastIndexingJobs': ?switch (lastIndexingJobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformKnowledgeBaseLastIndexingJob,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'projectId': ?projectId,
      'region': ?region,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
      'userId': ?userId,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedToAgentAt: pulumi.decodeOptional(
        map['addedToAgentAt'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      databaseId: pulumi.decodeOptional(map['databaseId'], pulumi.decodeString),
      embeddingModelUuid: pulumi.decodeOptional(
        map['embeddingModelUuid'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isPublic: pulumi.decodeOptional(map['isPublic'], pulumi.decodeBool),
      lastIndexingJobs: pulumi.decodeOptional(
        map['lastIndexingJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBaseLastIndexingJob.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
