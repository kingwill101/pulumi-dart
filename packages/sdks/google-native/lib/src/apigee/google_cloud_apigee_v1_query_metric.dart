// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// More info about Metric: https://docs.apigee.com/api-platform/analytics/analytics-reference#metrics
class const GoogleCloudApigeeV1QueryMetric({
  /// Alias for the metric. Alias will be used to replace metric name in query results.
  final pulumi.Input<String?>? alias,

  /// Aggregation function: avg, min, max, or sum.
  final pulumi.Input<String?>? function,

  /// Metric name.
  required final pulumi.Input<String> name,

  /// One of `+`, `-`, `/`, `%`, `*`.
  final pulumi.Input<String?>? operator,

  /// Operand value should be provided when operator is set.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'function': ?function,
      'name': name,
      'operator': ?operator,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      function: pulumi.decodeOptionalInput(
        map['function'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
