// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_identifier_patch.dart';
import 'metric_value_status_patch.dart';

/// ExternalMetricStatus indicates the current value of a global metric not associated with any Kubernetes object.
class const ExternalMetricStatusPatch({
  /// current contains the current value for the given metric
  final pulumi.Input<MetricValueStatusPatch?>? current,

  /// metric identifies the target metric by name and selector
  final pulumi.Input<MetricIdentifierPatch?>? metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'current':
          ?pulumi.Input.mapOptionalInputValue<
            MetricValueStatusPatch,
            Map<String, dynamic>
          >(current, (value) => value.toMap()),
      'metric':
          ?pulumi.Input.mapOptionalInputValue<
            MetricIdentifierPatch,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      current: pulumi.decodeOptionalObjectInput(
        map['current'],
        MetricValueStatusPatch.fromMap,
      ),
      metric: pulumi.decodeOptionalObjectInput(
        map['metric'],
        MetricIdentifierPatch.fromMap,
      ),
    );
  }
}
