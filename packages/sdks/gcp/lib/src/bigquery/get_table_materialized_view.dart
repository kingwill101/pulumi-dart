// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableMaterializedView({
  /// Allow non incremental materialized view definition. The default value is false.
  required final pulumi.Input<bool> allowNonIncrementalDefinition,

  /// Specifies if BigQuery should automatically refresh materialized view when the base table is updated. The default is true.
  required final pulumi.Input<bool> enableRefresh,

  /// A query whose result is persisted.
  required final pulumi.Input<String> query,

  /// Specifies maximum frequency at which this materialized view will be refreshed. The default is 1800000.
  required final pulumi.Input<int> refreshIntervalMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNonIncrementalDefinition': allowNonIncrementalDefinition,
      'enableRefresh': enableRefresh,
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
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      refreshIntervalMs: pulumi.decodeInput(
        map['refreshIntervalMs'],
        pulumi.decodeInt,
      ),
    );
  }
}
