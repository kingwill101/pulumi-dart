// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_quota_usage_metric_metric_dimension.dart';

class const GetServiceQuotaUsageMetric({
  /// The metric dimensions.
  required final pulumi.Input<List<GetServiceQuotaUsageMetricMetricDimension>>
  metricDimensions,

  /// The name of the metric.
  required final pulumi.Input<String> metricName,

  /// The namespace of the metric.
  required final pulumi.Input<String> metricNamespace,

  /// The metric statistic that AWS recommend you use when determining quota usage.
  required final pulumi.Input<String> metricStatisticRecommendation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDimensions':
          pulumi.Input.mapInputValue<
            List<GetServiceQuotaUsageMetricMetricDimension>,
            List<Map<String, dynamic>>
          >(
            metricDimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceQuotaUsageMetricMetricDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
      'metricNamespace': metricNamespace,
      'metricStatisticRecommendation': metricStatisticRecommendation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDimensions: pulumi.decodeInput(
        map['metricDimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceQuotaUsageMetricMetricDimension.fromMap,
        ),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      metricStatisticRecommendation: pulumi.decodeInput(
        map['metricStatisticRecommendation'],
        pulumi.decodeString,
      ),
    );
  }
}
