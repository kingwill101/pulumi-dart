// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_target_tracking_configuration_customized_metric_specification_metric_metric_stat_metric_dimension.dart';

class const PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetric({
  /// Dimensions of the metric.
  final pulumi.Input<
    List<
      PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetricDimension
    >?
  >?
  dimensions,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,

  /// Namespace of the metric.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetricDimension
            >,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetricDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
      'namespace': namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyTargetTrackingConfigurationCustomizedMetricSpecificationMetricMetricStatMetricDimension
              .fromMap,
        ),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
