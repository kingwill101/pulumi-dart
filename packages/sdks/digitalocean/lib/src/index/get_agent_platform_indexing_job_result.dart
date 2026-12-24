// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAgentPlatformIndexingJob.
class const GetAgentPlatformIndexingJobResult({
  final int? completedDatasources,
  final String? createdAt,
  final List<String>? dataSourceUuids,
  final String? finishedAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? knowledgeBaseUuid,
  final String? phase,
  final String? startedAt,
  final String? status,
  final int? tokens,
  final int? totalDatasources,
  final String? totalItemsFailed,
  final String? totalItemsIndexed,
  final String? totalItemsSkipped,
  final String? updatedAt,
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedDatasources': ?completedDatasources,
      'createdAt': ?createdAt,
      'dataSourceUuids': ?dataSourceUuids,
      'finishedAt': ?finishedAt,
      'id': ?id,
      'knowledgeBaseUuid': ?knowledgeBaseUuid,
      'phase': ?phase,
      'startedAt': ?startedAt,
      'status': ?status,
      'tokens': ?tokens,
      'totalDatasources': ?totalDatasources,
      'totalItemsFailed': ?totalItemsFailed,
      'totalItemsIndexed': ?totalItemsIndexed,
      'totalItemsSkipped': ?totalItemsSkipped,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedDatasources: pulumi.decodeOptional(
        map['completedDatasources'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dataSourceUuids: pulumi.decodeOptional(
        map['dataSourceUuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      finishedAt: pulumi.decodeOptional(map['finishedAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      knowledgeBaseUuid: pulumi.decodeOptional(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      phase: pulumi.decodeOptional(map['phase'], pulumi.decodeString),
      startedAt: pulumi.decodeOptional(map['startedAt'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tokens: pulumi.decodeOptional(map['tokens'], pulumi.decodeInt),
      totalDatasources: pulumi.decodeOptional(
        map['totalDatasources'],
        pulumi.decodeInt,
      ),
      totalItemsFailed: pulumi.decodeOptional(
        map['totalItemsFailed'],
        pulumi.decodeString,
      ),
      totalItemsIndexed: pulumi.decodeOptional(
        map['totalItemsIndexed'],
        pulumi.decodeString,
      ),
      totalItemsSkipped: pulumi.decodeOptional(
        map['totalItemsSkipped'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
