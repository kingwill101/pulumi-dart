// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_all_assets_stat_software_instance_data_point.dart';

class const ReportSummaryAllAssetsStatSoftwareInstance({
  /// (Output)
  /// Each data point in the chart is represented as a name-value pair
  /// with the name being the x-axis label, and the value being the y-axis
  /// value.
  /// Structure is documented below.
  final pulumi.Input<
    List<ReportSummaryAllAssetsStatSoftwareInstanceDataPoint>?
  >?
  dataPoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportSummaryAllAssetsStatSoftwareInstanceDataPoint>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryAllAssetsStatSoftwareInstanceDataPoint,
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
          ReportSummaryAllAssetsStatSoftwareInstanceDataPoint.fromMap,
        ),
      ),
    );
  }
}
