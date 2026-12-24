// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_table.dart';

/// Input properties used for looking up and filtering Pipeline resources.
class const PipelineState({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Indicates the reason for the failure of the Pipeline.
  final pulumi.Input<String?>? failureReason,
  final pulumi.Input<String?>? modifiedAt,

  /// Specifies the name of the Pipeline.
  final pulumi.Input<String?>? name,

  /// Indicates that a stream or sink has a newer version than the one this pipeline uses. Update Pipeline Tables moves the pipeline to the latest versions.
  final pulumi.Input<bool?>? outdated,

  /// Specifies SQL for the Pipeline processing flow.
  final pulumi.Input<String?>? sql,

  /// Indicates the current status of the Pipeline.
  final pulumi.Input<String?>? status,

  /// List of streams and sinks used by this pipeline.
  final pulumi.Input<List<PipelineTable>?>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'failureReason': ?failureReason,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'outdated': ?outdated,
      'sql': ?sql,
      'status': ?status,
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTable>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<PipelineTable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outdated: pulumi.decodeOptionalInput(map['outdated'], pulumi.decodeBool),
      sql: pulumi.decodeOptionalInput(map['sql'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(value, PipelineTable.fromMap),
      ),
    );
  }
}
