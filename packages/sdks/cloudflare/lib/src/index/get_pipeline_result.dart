// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_table.dart';

/// Result data returned by getPipeline.
class const GetPipelineResult({
  /// Specifies the public ID of the account.
  final String? accountId,
  final String? createdAt,

  /// Indicates the reason for the failure of the Pipeline.
  final String? failureReason,

  /// Specifies the public ID of the pipeline.
  final String? id,
  final String? modifiedAt,

  /// Indicates the name of the Pipeline.
  final String? name,

  /// Indicates that a stream or sink has a newer version than the one this pipeline uses. Update Pipeline Tables moves the pipeline to the latest versions.
  final bool? outdated,

  /// Specifies the public ID of the pipeline.
  final String? pipelineId,

  /// Specifies SQL for the Pipeline processing flow.
  final String? sql,

  /// Indicates the current status of the Pipeline.
  final String? status,

  /// List of streams and sinks used by this pipeline.
  final List<GetPipelineTable>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'failureReason': ?failureReason,
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'outdated': ?outdated,
      'pipelineId': ?pipelineId,
      'sql': ?sql,
      'status': ?status,
      'tables': ?switch (tables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPipelineTable, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outdated: pulumi.decodeOptional(map['outdated'], pulumi.decodeBool),
      pipelineId: pulumi.decodeOptional(map['pipelineId'], pulumi.decodeString),
      sql: pulumi.decodeOptional(map['sql'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tables: pulumi.decodeOptional(
        map['tables'],
        (value) => pulumi.decodeObjectList(value, GetPipelineTable.fromMap),
      ),
    );
  }
}
