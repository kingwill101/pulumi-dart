// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableMaterializedView({
  /// Allow non incremental materialized view definition.
  /// The default value is false.
  final pulumi.Input<bool?>? allowNonIncrementalDefinition,

  /// Specifies whether to use BigQuery's automatic refresh for this materialized view when the base table is updated.
  /// The default value is true.
  final pulumi.Input<bool?>? enableRefresh,

  /// A query whose result is persisted.
  required final pulumi.Input<String> query,

  /// The maximum frequency at which this materialized view will be refreshed.
  /// The default value is 1800000
  final pulumi.Input<int?>? refreshIntervalMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNonIncrementalDefinition': ?allowNonIncrementalDefinition,
      'enableRefresh': ?enableRefresh,
      'query': query,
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
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      refreshIntervalMs: pulumi.decodeOptionalInput(
        map['refreshIntervalMs'],
        pulumi.decodeInt,
      ),
    );
  }
}
