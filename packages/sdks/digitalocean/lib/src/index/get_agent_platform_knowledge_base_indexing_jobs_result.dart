// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_knowledge_base_indexing_jobs_job.dart';
import 'get_agent_platform_knowledge_base_indexing_jobs_meta.dart';

/// Result data returned by getAgentPlatformKnowledgeBaseIndexingJobs.
class const GetAgentPlatformKnowledgeBaseIndexingJobsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformKnowledgeBaseIndexingJobsJob>? jobs,
  final String? knowledgeBaseUuid,
  final List<GetAgentPlatformKnowledgeBaseIndexingJobsMeta>? metas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'jobs': ?switch (jobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformKnowledgeBaseIndexingJobsJob,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'knowledgeBaseUuid': ?knowledgeBaseUuid,
      'metas': ?switch (metas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformKnowledgeBaseIndexingJobsMeta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobs: pulumi.decodeOptional(
        map['jobs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBaseIndexingJobsJob.fromMap,
        ),
      ),
      knowledgeBaseUuid: pulumi.decodeOptional(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      metas: pulumi.decodeOptional(
        map['metas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBaseIndexingJobsMeta.fromMap,
        ),
      ),
    );
  }
}
