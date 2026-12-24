// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_all_assets_stat_operating_system_data_point.dart';

class const ReportSummaryAllAssetsStatOperatingSystem({
  /// (Output)
  /// Each data point in the chart is represented as a name-value pair
  /// with the name being the x-axis label, and the value being the y-axis
  /// value.
  /// Structure is documented below.
  final pulumi.Input<List<ReportSummaryAllAssetsStatOperatingSystemDataPoint>?>?
  dataPoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatOperatingSystemDataPoint>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatOperatingSystemDataPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryAllAssetsStatOperatingSystemDataPoint.fromMap,
        ),
      ),
    );
  }
}
