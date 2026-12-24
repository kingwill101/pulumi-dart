// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformKnowledgeBaseIndexingJobsJob({
  /// Number of datasources indexed completed
  required final pulumi.Input<int> completedDatasources,

  /// Creation timestamp
  required final pulumi.Input<String> createdAt,

  /// List of data source UUIDs
  required final pulumi.Input<List<String>> dataSourceUuids,

  /// Finish timestamp
  required final pulumi.Input<String> finishedAt,

  /// Knowledge base UUID
  required final pulumi.Input<String> knowledgeBaseUuid,

  /// Current phase of the batch job
  required final pulumi.Input<String> phase,

  /// Start timestamp
  required final pulumi.Input<String> startedAt,

  /// Status of the indexing job
  required final pulumi.Input<String> status,

  /// Number of tokens
  required final pulumi.Input<int> tokens,

  /// Total number of datasources being indexed
  required final pulumi.Input<int> totalDatasources,

  /// Total items failed
  required final pulumi.Input<String> totalItemsFailed,

  /// Total items indexed
  required final pulumi.Input<String> totalItemsIndexed,

  /// Total items skipped
  required final pulumi.Input<String> totalItemsSkipped,

  /// Last update timestamp
  required final pulumi.Input<String> updatedAt,

  /// Unique identifier of the indexing job
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedDatasources': completedDatasources,
      'createdAt': createdAt,
      'dataSourceUuids': dataSourceUuids,
      'finishedAt': finishedAt,
      'knowledgeBaseUuid': knowledgeBaseUuid,
      'phase': phase,
      'startedAt': startedAt,
      'status': status,
      'tokens': tokens,
      'totalDatasources': totalDatasources,
      'totalItemsFailed': totalItemsFailed,
      'totalItemsIndexed': totalItemsIndexed,
      'totalItemsSkipped': totalItemsSkipped,
      'updatedAt': updatedAt,
      'uuid': uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedDatasources: pulumi.decodeInput(
        map['completedDatasources'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dataSourceUuids: pulumi.decodeInput(
        map['dataSourceUuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      finishedAt: pulumi.decodeInput(map['finishedAt'], pulumi.decodeString),
      knowledgeBaseUuid: pulumi.decodeInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      phase: pulumi.decodeInput(map['phase'], pulumi.decodeString),
      startedAt: pulumi.decodeInput(map['startedAt'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tokens: pulumi.decodeInput(map['tokens'], pulumi.decodeInt),
      totalDatasources: pulumi.decodeInput(
        map['totalDatasources'],
        pulumi.decodeInt,
      ),
      totalItemsFailed: pulumi.decodeInput(
        map['totalItemsFailed'],
        pulumi.decodeString,
      ),
      totalItemsIndexed: pulumi.decodeInput(
        map['totalItemsIndexed'],
        pulumi.decodeString,
      ),
      totalItemsSkipped: pulumi.decodeInput(
        map['totalItemsSkipped'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
