// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sinks_result.dart';

/// Result data returned by getPipelineSinks.
class const GetPipelineSinksInvokeResult({
  /// Specifies the public ID of the account.
  final String? accountId,

  /// Sort direction.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filters sinks by name (case-insensitive substring).
  final String? name,

  /// Sorts sinks by this field. Defaults to `createdAt`.
  /// Available values: "name", "createdAt".
  final String? orderBy,
  final String? pipelineId,

  /// The items returned by the data source
  final List<GetPipelineSinksResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'orderBy': ?orderBy,
      'pipelineId': ?pipelineId,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPipelineSinksResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      pipelineId: pulumi.decodeOptional(map['pipelineId'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetPipelineSinksResult.fromMap),
      ),
    );
  }
}
