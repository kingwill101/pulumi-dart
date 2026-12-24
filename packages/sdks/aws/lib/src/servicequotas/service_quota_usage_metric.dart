// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_quota_usage_metric_metric_dimension.dart';

class const ServiceQuotaUsageMetric({
  /// The metric dimensions.
  final pulumi.Input<List<ServiceQuotaUsageMetricMetricDimension>?>?
  metricDimensions,

  /// The name of the metric.
  final pulumi.Input<String?>? metricName,

  /// The namespace of the metric.
  final pulumi.Input<String?>? metricNamespace,

  /// The metric statistic that AWS recommend you use when determining quota usage.
  final pulumi.Input<String?>? metricStatisticRecommendation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceQuotaUsageMetricMetricDimension>,
            List<Map<String, dynamic>>
          >(
            metricDimensions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceQuotaUsageMetricMetricDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': ?metricName,
      'metricNamespace': ?metricNamespace,
      'metricStatisticRecommendation': ?metricStatisticRecommendation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDimensions: pulumi.decodeOptionalInput(
        map['metricDimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceQuotaUsageMetricMetricDimension.fromMap,
        ),
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      metricNamespace: pulumi.decodeOptionalInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      metricStatisticRecommendation: pulumi.decodeOptionalInput(
        map['metricStatisticRecommendation'],
        pulumi.decodeString,
      ),
    );
  }
}
