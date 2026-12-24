// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MaterializedViewDefinitionResponse({
  /// [Optional] Allow non incremental materialized view definition. The default value is "false".
  required final pulumi.Input<bool> allowNonIncrementalDefinition,

  /// [Optional] [TrustedTester] Enable automatic refresh of the materialized view when the base table is updated. The default value is "true".
  required final pulumi.Input<bool> enableRefresh,

  /// [TrustedTester] The time when this materialized view was last modified, in milliseconds since the epoch.
  required final pulumi.Input<String> lastRefreshTime,

  /// [Optional] Max staleness of data that could be returned when materizlized view is queried (formatted as Google SQL Interval type).
  required final pulumi.Input<String> maxStaleness,

  /// [Required] A query whose result is persisted.
  required final pulumi.Input<String> query,

  /// [Optional] [TrustedTester] The maximum frequency at which this materialized view will be refreshed. The default value is "1800000" (30 minutes).
  required final pulumi.Input<String> refreshIntervalMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNonIncrementalDefinition': allowNonIncrementalDefinition,
      'enableRefresh': enableRefresh,
      'lastRefreshTime': lastRefreshTime,
      'maxStaleness': maxStaleness,
      'query': query,
      'refreshIntervalMs': refreshIntervalMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNonIncrementalDefinition: pulumi.decodeInput(
        map['allowNonIncrementalDefinition'],
        pulumi.decodeBool,
      ),
      enableRefresh: pulumi.decodeInput(
        map['enableRefresh'],
        pulumi.decodeBool,
      ),
      lastRefreshTime: pulumi.decodeInput(
        map['lastRefreshTime'],
        pulumi.decodeString,
      ),
      maxStaleness: pulumi.decodeInput(
        map['maxStaleness'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      refreshIntervalMs: pulumi.decodeInput(
        map['refreshIntervalMs'],
        pulumi.decodeString,
      ),
    );
  }
}
