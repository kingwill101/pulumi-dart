// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_pipeline_sinks_get_pipeline_sinks_args_doc}
/// Arguments for getPipelineSinks.
/// {@endtemplate}
/// {@macro pulumi_index_get_pipeline_sinks_get_pipeline_sinks_args_doc}
class const GetPipelineSinksArgs({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,

  /// Sort direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filters sinks by name (case-insensitive substring).
  final pulumi.Input<String?>? name,

  /// Sorts sinks by this field. Defaults to `createdAt`.
  /// Available values: "name", "createdAt".
  final pulumi.Input<String?>? orderBy,
  final pulumi.Input<String?>? pipelineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'orderBy': ?orderBy,
      'pipelineId': ?pipelineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      pipelineId: pulumi.decodeOptionalInput(
        map['pipelineId'],
        pulumi.decodeString,
      ),
    );
  }
}
