// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_knowledge_base_indexing_jobs_job.dart';
import 'get_gradientai_knowledge_base_indexing_jobs_meta.dart';

/// Result data returned by getGradientaiKnowledgeBaseIndexingJobs.
class const GetGradientaiKnowledgeBaseIndexingJobsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiKnowledgeBaseIndexingJobsJob>? jobs,
  final String? knowledgeBaseUuid,
  final List<GetGradientaiKnowledgeBaseIndexingJobsMeta>? metas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'jobs': ?switch (jobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiKnowledgeBaseIndexingJobsJob,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'knowledgeBaseUuid': ?knowledgeBaseUuid,
      'metas': ?switch (metas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiKnowledgeBaseIndexingJobsMeta,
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
          GetGradientaiKnowledgeBaseIndexingJobsJob.fromMap,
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
          GetGradientaiKnowledgeBaseIndexingJobsMeta.fromMap,
        ),
      ),
    );
  }
}
