// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_knowledge_base_last_indexing_job.dart';

/// {@template pulumi_index_get_agent_platform_knowledge_base_get_agent_platform_knowledge_base_args_doc}
/// Arguments for getAgentPlatformKnowledgeBase.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_knowledge_base_get_agent_platform_knowledge_base_args_doc}
class const GetAgentPlatformKnowledgeBaseArgs({
  final pulumi.Input<String?>? addedToAgentAt,
  final pulumi.Input<String?>? databaseId,
  final pulumi.Input<String?>? embeddingModelUuid,
  final pulumi.Input<bool?>? isPublic,
  final pulumi.Input<List<GetAgentPlatformKnowledgeBaseLastIndexingJob>?>?
  lastIndexingJobs,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? projectId,
  final pulumi.Input<String?>? region,
  final pulumi.Input<List<String>?>? tags,
  final pulumi.Input<String?>? userId,
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedToAgentAt': ?addedToAgentAt,
      'databaseId': ?databaseId,
      'embeddingModelUuid': ?embeddingModelUuid,
      'isPublic': ?isPublic,
      'lastIndexingJobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformKnowledgeBaseLastIndexingJob>,
            List<Map<String, dynamic>>
          >(
            lastIndexingJobs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformKnowledgeBaseLastIndexingJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'projectId': ?projectId,
      'region': ?region,
      'tags': ?tags,
      'userId': ?userId,
      'uuid': ?uuid,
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
      embeddingModelUuid: pulumi.decodeOptionalInput(
        map['embeddingModelUuid'],
        pulumi.decodeString,
      ),
      isPublic: pulumi.decodeOptionalInput(map['isPublic'], pulumi.decodeBool),
      lastIndexingJobs: pulumi.decodeOptionalInput(
        map['lastIndexingJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBaseLastIndexingJob.fromMap,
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
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
