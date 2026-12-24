// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateKnowledgeBaseLastIndexingJob({
  /// Number of completed datasources in the last indexing job
  final pulumi.Input<int?>? completedDatasources,

  /// Created At timestamp for the last indexing job
  required final pulumi.Input<String> createdAt,

  /// Datasource UUIDs for the last indexing job
  final pulumi.Input<List<String>?>? dataSourceUuids,

  /// Timestamp when the last indexing job finished
  required final pulumi.Input<String> finishedAt,

  /// UUID  of the Knowledge Base for the last indexing job
  required final pulumi.Input<String> knowledgeBaseUuid,

  /// Phase of the last indexing job
  final pulumi.Input<String?>? phase,

  /// Timestamp when the last indexing job started
  required final pulumi.Input<String> startedAt,

  /// Number of tokens processed in the last indexing job
  final pulumi.Input<int?>? tokens,

  /// Total number of datasources in the last indexing job
  final pulumi.Input<int?>? totalDatasources,

  /// Timestamp when the last indexing job updated
  required final pulumi.Input<String> updatedAt,

  /// UUID  of the last indexing job
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedDatasources': ?completedDatasources,
      'createdAt': createdAt,
      'dataSourceUuids': ?dataSourceUuids,
      'finishedAt': finishedAt,
      'knowledgeBaseUuid': knowledgeBaseUuid,
      'phase': ?phase,
      'startedAt': startedAt,
      'tokens': ?tokens,
      'totalDatasources': ?totalDatasources,
      'updatedAt': updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedDatasources: pulumi.decodeOptionalInput(
        map['completedDatasources'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dataSourceUuids: pulumi.decodeOptionalInput(
        map['dataSourceUuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      finishedAt: pulumi.decodeInput(map['finishedAt'], pulumi.decodeString),
      knowledgeBaseUuid: pulumi.decodeInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
      startedAt: pulumi.decodeInput(map['startedAt'], pulumi.decodeString),
      tokens: pulumi.decodeOptionalInput(map['tokens'], pulumi.decodeInt),
      totalDatasources: pulumi.decodeOptionalInput(
        map['totalDatasources'],
        pulumi.decodeInt,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
