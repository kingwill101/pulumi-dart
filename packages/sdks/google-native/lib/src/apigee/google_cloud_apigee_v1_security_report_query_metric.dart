// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metric of the Query
class const GoogleCloudApigeeV1SecurityReportQueryMetric({
  /// Aggregation function: avg, min, max, or sum.
  final pulumi.Input<String?>? aggregationFunction,

  /// Alias for the metric. Alias will be used to replace metric name in query results.
  final pulumi.Input<String?>? alias,

  /// Metric name.
  required final pulumi.Input<String> name,

  /// One of `+`, `-`, `/`, `%`, `*`.
  final pulumi.Input<String?>? operator,

  /// Operand value should be provided when operator is set.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationFunction': ?aggregationFunction,
      'alias': ?alias,
      'name': name,
      'operator': ?operator,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationFunction: pulumi.decodeOptionalInput(
        map['aggregationFunction'],
        pulumi.decodeString,
      ),
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
