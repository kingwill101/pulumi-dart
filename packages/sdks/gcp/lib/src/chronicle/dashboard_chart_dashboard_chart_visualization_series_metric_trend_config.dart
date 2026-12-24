// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesMetricTrendConfig({
  /// Possible values are: `METRIC_DISPLAY_TREND_UNSPECIFIED`, `METRIC_DISPLAY_TREND_ABSOLUTE_VALUE`, `METRIC_DISPLAY_TREND_PERCENTAGE`, `METRIC_DISPLAY_TREND_ABSOLUTE_VALUE_AND_PERCENTAGE`.
  final pulumi.Input<String?>? metricDisplayTrend,

  /// Possible values are: `METRIC_FORMAT_UNSPECIFIED`, `METRIC_FORMAT_NUMBER`, `METRIC_FORMAT_PLAIN_TEXT`.
  final pulumi.Input<String?>? metricFormat,

  /// Possible values are: `METRIC_TREND_TYPE_UNSPECIFIED`, `METRIC_TREND_TYPE_REGULAR`, `METRIC_TREND_TYPE_INVERSE`.
  final pulumi.Input<String?>? metricTrendType,

  /// (Optional)
  final pulumi.Input<bool?>? showMetricTrend,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDisplayTrend': ?metricDisplayTrend,
      'metricFormat': ?metricFormat,
      'metricTrendType': ?metricTrendType,
      'showMetricTrend': ?showMetricTrend,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDisplayTrend: pulumi.decodeOptionalInput(
        map['metricDisplayTrend'],
        pulumi.decodeString,
      ),
      metricFormat: pulumi.decodeOptionalInput(
        map['metricFormat'],
        pulumi.decodeString,
      ),
      metricTrendType: pulumi.decodeOptionalInput(
        map['metricTrendType'],
        pulumi.decodeString,
      ),
      showMetricTrend: pulumi.decodeOptionalInput(
        map['showMetricTrend'],
        pulumi.decodeBool,
      ),
    );
  }
}
