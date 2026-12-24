// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_identifier.dart';
import 'metric_value_status.dart';

/// PodsMetricStatus indicates the current value of a metric describing each pod in the current scale target (for example, transactions-processed-per-second).
class const PodsMetricStatus({
  /// current contains the current value for the given metric
  required final pulumi.Input<MetricValueStatus> current,

  /// metric identifies the target metric by name and selector
  required final pulumi.Input<MetricIdentifier> metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'current':
          pulumi.Input.mapInputValue<MetricValueStatus, Map<String, dynamic>>(
            current,
            (value) => value.toMap(),
          ),
      'metric':
          pulumi.Input.mapInputValue<MetricIdentifier, Map<String, dynamic>>(
            metric,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      current: pulumi.decodeObjectInput(
        map['current'],
        MetricValueStatus.fromMap,
      ),
      metric: pulumi.decodeObjectInput(map['metric'], MetricIdentifier.fromMap),
    );
  }
}
