// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_identifier.dart';
import 'metric_target.dart';

/// PodsMetricSource indicates how to scale on a metric describing each pod in the current scale target (for example, transactions-processed-per-second). The values will be averaged together before being compared to the target value.
class const PodsMetricSource({
  /// metric identifies the target metric by name and selector
  required final pulumi.Input<MetricIdentifier> metric,

  /// target specifies the target value for the given metric
  required final pulumi.Input<MetricTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric':
          pulumi.Input.mapInputValue<MetricIdentifier, Map<String, dynamic>>(
            metric,
            (value) => value.toMap(),
          ),
      'target': pulumi.Input.mapInputValue<MetricTarget, Map<String, dynamic>>(
        target,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeObjectInput(map['metric'], MetricIdentifier.fromMap),
      target: pulumi.decodeObjectInput(map['target'], MetricTarget.fromMap),
    );
  }
}
