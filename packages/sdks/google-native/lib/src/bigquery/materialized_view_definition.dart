// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MaterializedViewDefinition({
  /// [Optional] Allow non incremental materialized view definition. The default value is "false".
  final pulumi.Input<bool?>? allowNonIncrementalDefinition,

  /// [Optional] [TrustedTester] Enable automatic refresh of the materialized view when the base table is updated. The default value is "true".
  final pulumi.Input<bool?>? enableRefresh,

  /// [Optional] Max staleness of data that could be returned when materizlized view is queried (formatted as Google SQL Interval type).
  final pulumi.Input<String?>? maxStaleness,

  /// [Required] A query whose result is persisted.
  final pulumi.Input<String?>? query,

  /// [Optional] [TrustedTester] The maximum frequency at which this materialized view will be refreshed. The default value is "1800000" (30 minutes).
  final pulumi.Input<String?>? refreshIntervalMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNonIncrementalDefinition': ?allowNonIncrementalDefinition,
      'enableRefresh': ?enableRefresh,
      'maxStaleness': ?maxStaleness,
      'query': ?query,
      'refreshIntervalMs': ?refreshIntervalMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNonIncrementalDefinition: pulumi.decodeOptionalInput(
        map['allowNonIncrementalDefinition'],
        pulumi.decodeBool,
      ),
      enableRefresh: pulumi.decodeOptionalInput(
        map['enableRefresh'],
        pulumi.decodeBool,
      ),
      maxStaleness: pulumi.decodeOptionalInput(
        map['maxStaleness'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      refreshIntervalMs: pulumi.decodeOptionalInput(
        map['refreshIntervalMs'],
        pulumi.decodeString,
      ),
    );
  }
}
