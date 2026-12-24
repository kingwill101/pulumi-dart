// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_chart_view_spark_chart_type.dart';

/// A sparkChart is a small chart suitable for inclusion in a table-cell or inline in text. This message contains the configuration for a sparkChart to show up on a Scorecard, showing recent trends of the scorecard's timeseries.
class const SparkChartView({
  /// The lower bound on data point frequency in the chart implemented by specifying the minimum alignment period to use in a time series query. For example, if the data is published once every 10 minutes it would not make sense to fetch and align data at one minute intervals. This field is optional and exists only as a hint.
  final pulumi.Input<String?>? minAlignmentPeriod,

  /// The type of sparkchart to show in this chartView.
  required final pulumi.Input<SparkChartViewSparkChartType> sparkChartType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minAlignmentPeriod': ?minAlignmentPeriod,
      'sparkChartType':
          pulumi.Input.mapInputValue<SparkChartViewSparkChartType, String>(
            sparkChartType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minAlignmentPeriod: pulumi.decodeOptionalInput(
        map['minAlignmentPeriod'],
        pulumi.decodeString,
      ),
      sparkChartType: pulumi.decodeEnumInput(
        map['sparkChartType'],
        SparkChartViewSparkChartType.fromValue,
      ),
    );
  }
}
