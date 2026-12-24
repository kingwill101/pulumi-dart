// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'axis_response.dart';
import 'chart_options_response.dart';
import 'data_set_response.dart';
import 'threshold_response.dart';

/// A chart that displays data on a 2D (X and Y axes) plane.
class const XyChartResponse({
  /// Display options for the chart.
  required final pulumi.Input<ChartOptionsResponse> chartOptions,

  /// The data displayed in this chart.
  required final pulumi.Input<List<DataSetResponse>> dataSets,

  /// Threshold lines drawn horizontally across the chart.
  required final pulumi.Input<List<ThresholdResponse>> thresholds,

  /// The duration used to display a comparison chart. A comparison chart simultaneously shows values from two similar-length time periods (e.g., week-over-week metrics). The duration must be positive, and it can only be applied to charts with data sets of LINE plot type.
  required final pulumi.Input<String> timeshiftDuration,

  /// The properties applied to the x-axis.
  required final pulumi.Input<AxisResponse> xAxis,

  /// The properties applied to the y2-axis.
  required final pulumi.Input<AxisResponse> y2Axis,

  /// The properties applied to the y-axis.
  required final pulumi.Input<AxisResponse> yAxis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartOptions':
          pulumi.Input.mapInputValue<
            ChartOptionsResponse,
            Map<String, dynamic>
          >(chartOptions, (value) => value.toMap()),
      'dataSets':
          pulumi.Input.mapInputValue<
            List<DataSetResponse>,
            List<Map<String, dynamic>>
          >(
            dataSets,
            (value) =>
                pulumi.Input.encodeList<DataSetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'thresholds':
          pulumi.Input.mapInputValue<
            List<ThresholdResponse>,
            List<Map<String, dynamic>>
          >(
            thresholds,
            (value) =>
                pulumi.Input.encodeList<
                  ThresholdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeshiftDuration': timeshiftDuration,
      'xAxis': pulumi.Input.mapInputValue<AxisResponse, Map<String, dynamic>>(
        xAxis,
        (value) => value.toMap(),
      ),
      'y2Axis': pulumi.Input.mapInputValue<AxisResponse, Map<String, dynamic>>(
        y2Axis,
        (value) => value.toMap(),
      ),
      'yAxis': pulumi.Input.mapInputValue<AxisResponse, Map<String, dynamic>>(
        yAxis,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartOptions: pulumi.decodeObjectInput(
        map['chartOptions'],
        ChartOptionsResponse.fromMap,
      ),
      dataSets: pulumi.decodeInput(
        map['dataSets'],
        (value) => pulumi.decodeObjectList(value, DataSetResponse.fromMap),
      ),
      thresholds: pulumi.decodeInput(
        map['thresholds'],
        (value) => pulumi.decodeObjectList(value, ThresholdResponse.fromMap),
      ),
      timeshiftDuration: pulumi.decodeInput(
        map['timeshiftDuration'],
        pulumi.decodeString,
      ),
      xAxis: pulumi.decodeObjectInput(map['xAxis'], AxisResponse.fromMap),
      y2Axis: pulumi.decodeObjectInput(map['y2Axis'], AxisResponse.fromMap),
      yAxis: pulumi.decodeObjectInput(map['yAxis'], AxisResponse.fromMap),
    );
  }
}
