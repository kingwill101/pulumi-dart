// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AgentPlatformIndexingJobCancel resources.
class const AgentPlatformIndexingJobCancelState({
  /// Number of data sources that were completed before cancellation.
  final pulumi.Input<int?>? completedDatasources,

  /// When the indexing job was created.
  final pulumi.Input<String?>? createdAt,

  /// List of data source UUIDs associated with this indexing job.
  final pulumi.Input<List<String>?>? dataSourceUuids,

  /// When the indexing job was finished.
  final pulumi.Input<String?>? finishedAt,

  /// The UUID of the knowledge base associated with this indexing job.
  final pulumi.Input<String?>? knowledgeBaseUuid,

  /// Current phase of the indexing job.
  final pulumi.Input<String?>? phase,

  /// When the indexing job was started.
  final pulumi.Input<String?>? startedAt,

  /// The status of the indexing job after cancellation.
  final pulumi.Input<String?>? status,

  /// Number of tokens processed before cancellation.
  final pulumi.Input<int?>? tokens,

  /// Total number of data sources in the indexing job.
  final pulumi.Input<int?>? totalDatasources,

  /// Total number of items that failed during indexing.
  final pulumi.Input<int?>? totalItemsFailed,

  /// Total number of items that were successfully indexed.
  final pulumi.Input<int?>? totalItemsIndexed,

  /// Total number of items that were skipped during indexing.
  final pulumi.Input<int?>? totalItemsSkipped,

  /// When the indexing job was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The UUID of the indexing job to cancel.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedDatasources': ?completedDatasources,
      'createdAt': ?createdAt,
      'dataSourceUuids': ?dataSourceUuids,
      'finishedAt': ?finishedAt,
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
      completedDatasources: pulumi.decodeOptionalInput(
        map['completedDatasources'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataSourceUuids: pulumi.decodeOptionalInput(
        map['dataSourceUuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      finishedAt: pulumi.decodeOptionalInput(
        map['finishedAt'],
        pulumi.decodeString,
      ),
      knowledgeBaseUuid: pulumi.decodeOptionalInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
      startedAt: pulumi.decodeOptionalInput(
        map['startedAt'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tokens: pulumi.decodeOptionalInput(map['tokens'], pulumi.decodeInt),
      totalDatasources: pulumi.decodeOptionalInput(
        map['totalDatasources'],
        pulumi.decodeInt,
      ),
      totalItemsFailed: pulumi.decodeOptionalInput(
        map['totalItemsFailed'],
        pulumi.decodeInt,
      ),
      totalItemsIndexed: pulumi.decodeOptionalInput(
        map['totalItemsIndexed'],
        pulumi.decodeInt,
      ),
      totalItemsSkipped: pulumi.decodeOptionalInput(
        map['totalItemsSkipped'],
        pulumi.decodeInt,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
