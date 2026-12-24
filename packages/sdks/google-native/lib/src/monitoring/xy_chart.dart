// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'axis.dart';
import 'chart_options.dart';
import 'data_set.dart';
import 'threshold.dart';

/// A chart that displays data on a 2D (X and Y axes) plane.
class const XyChart({
  /// Display options for the chart.
  final pulumi.Input<ChartOptions?>? chartOptions,

  /// The data displayed in this chart.
  required final pulumi.Input<List<DataSet>> dataSets,

  /// Threshold lines drawn horizontally across the chart.
  final pulumi.Input<List<Threshold>?>? thresholds,

  /// The duration used to display a comparison chart. A comparison chart simultaneously shows values from two similar-length time periods (e.g., week-over-week metrics). The duration must be positive, and it can only be applied to charts with data sets of LINE plot type.
  final pulumi.Input<String?>? timeshiftDuration,

  /// The properties applied to the x-axis.
  final pulumi.Input<Axis?>? xAxis,

  /// The properties applied to the y2-axis.
  final pulumi.Input<Axis?>? y2Axis,

  /// The properties applied to the y-axis.
  final pulumi.Input<Axis?>? yAxis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ChartOptions,
            Map<String, dynamic>
          >(chartOptions, (value) => value.toMap()),
      'dataSets':
          pulumi.Input.mapInputValue<List<DataSet>, List<Map<String, dynamic>>>(
            dataSets,
            (value) => pulumi.Input.encodeList<DataSet, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'thresholds':
          ?pulumi.Input.mapOptionalInputValue<
            List<Threshold>,
            List<Map<String, dynamic>>
          >(
            thresholds,
            (value) => pulumi.Input.encodeList<Threshold, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'timeshiftDuration': ?timeshiftDuration,
      'xAxis': ?pulumi.Input.mapOptionalInputValue<Axis, Map<String, dynamic>>(
        xAxis,
        (value) => value.toMap(),
      ),
      'y2Axis': ?pulumi.Input.mapOptionalInputValue<Axis, Map<String, dynamic>>(
        y2Axis,
        (value) => value.toMap(),
      ),
      'yAxis': ?pulumi.Input.mapOptionalInputValue<Axis, Map<String, dynamic>>(
        yAxis,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartOptions: pulumi.decodeOptionalObjectInput(
        map['chartOptions'],
        ChartOptions.fromMap,
      ),
      dataSets: pulumi.decodeInput(
        map['dataSets'],
        (value) => pulumi.decodeObjectList(value, DataSet.fromMap),
      ),
      thresholds: pulumi.decodeOptionalInput(
        map['thresholds'],
        (value) => pulumi.decodeObjectList(value, Threshold.fromMap),
      ),
      timeshiftDuration: pulumi.decodeOptionalInput(
        map['timeshiftDuration'],
        pulumi.decodeString,
      ),
      xAxis: pulumi.decodeOptionalObjectInput(map['xAxis'], Axis.fromMap),
      y2Axis: pulumi.decodeOptionalObjectInput(map['y2Axis'], Axis.fromMap),
      yAxis: pulumi.decodeOptionalObjectInput(map['yAxis'], Axis.fromMap),
    );
  }
}
