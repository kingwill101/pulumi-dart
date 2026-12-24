// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_chart_data_data_point_response_migrationcenter_v1alpha1.dart';

/// Describes a collection of data points rendered as a Chart.
class const ReportSummaryChartDataResponseMigrationcenterV1alpha1({
  /// Each data point in the chart is represented as a name-value pair with the name being the x-axis label, and the value being the y-axis value.
  required final pulumi.Input<
    List<ReportSummaryChartDataDataPointResponseMigrationcenterV1alpha1>
  >
  dataPoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          pulumi.Input.mapInputValue<
            List<
              ReportSummaryChartDataDataPointResponseMigrationcenterV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryChartDataDataPointResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeInput(
        map['dataPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryChartDataDataPointResponseMigrationcenterV1alpha1
              .fromMap,
        ),
      ),
    );
  }
}
