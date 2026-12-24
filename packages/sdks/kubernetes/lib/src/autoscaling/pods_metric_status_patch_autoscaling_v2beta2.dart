// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_identifier_patch_autoscaling_v2beta2.dart';
import 'metric_value_status_patch_autoscaling_v2beta2.dart';

/// PodsMetricStatus indicates the current value of a metric describing each pod in the current scale target (for example, transactions-processed-per-second).
class const PodsMetricStatusPatchAutoscalingV2beta2({
  /// current contains the current value for the given metric
  final pulumi.Input<MetricValueStatusPatchAutoscalingV2beta2?>? current,

  /// metric identifies the target metric by name and selector
  final pulumi.Input<MetricIdentifierPatchAutoscalingV2beta2?>? metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'current':
          ?pulumi.Input.mapOptionalInputValue<
            MetricValueStatusPatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'metric':
          ?pulumi.Input.mapOptionalInputValue<
            MetricIdentifierPatchAutoscalingV2beta2,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      current: pulumi.decodeOptionalObjectInput(
        map['current'],
        MetricValueStatusPatchAutoscalingV2beta2.fromMap,
      ),
      metric: pulumi.decodeOptionalObjectInput(
        map['metric'],
        MetricIdentifierPatchAutoscalingV2beta2.fromMap,
      ),
    );
  }
}
