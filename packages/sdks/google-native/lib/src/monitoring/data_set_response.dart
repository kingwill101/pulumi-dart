// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'breakdown_response.dart';
import 'dimension_response.dart';
import 'measure_response.dart';
import 'time_series_query_response.dart';

/// Groups a time series query definition with charting options.
class const DataSetResponse({
  /// Optional. The collection of breakdowns to be applied to the dataset.
  required final pulumi.Input<List<BreakdownResponse>> breakdowns,

  /// Optional. A collection of dimension columns.
  required final pulumi.Input<List<DimensionResponse>> dimensions,

  /// A template string for naming TimeSeries in the resulting data set. This should be a string with interpolations of the form ${label_name}, which will resolve to the label's value.
  required final pulumi.Input<String> legendTemplate,

  /// Optional. A collection of measures.
  required final pulumi.Input<List<MeasureResponse>> measures,

  /// Optional. The lower bound on data point frequency for this data set, implemented by specifying the minimum alignment period to use in a time series query For example, if the data is published once every 10 minutes, the min_alignment_period should be at least 10 minutes. It would not make sense to fetch and align data at one minute intervals.
  required final pulumi.Input<String> minAlignmentPeriod,

  /// How this data should be plotted on the chart.
  required final pulumi.Input<String> plotType,

  /// Optional. The target axis to use for plotting the metric.
  required final pulumi.Input<String> targetAxis,

  /// Fields for querying time series data from the Stackdriver metrics API.
  required final pulumi.Input<TimeSeriesQueryResponse> timeSeriesQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'breakdowns':
          pulumi.Input.mapInputValue<
            List<BreakdownResponse>,
            List<Map<String, dynamic>>
          >(
            breakdowns,
            (value) =>
                pulumi.Input.encodeList<
                  BreakdownResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<DimensionResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  DimensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'legendTemplate': legendTemplate,
      'measures':
          pulumi.Input.mapInputValue<
            List<MeasureResponse>,
            List<Map<String, dynamic>>
          >(
            measures,
            (value) =>
                pulumi.Input.encodeList<MeasureResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'minAlignmentPeriod': minAlignmentPeriod,
      'plotType': plotType,
      'targetAxis': targetAxis,
      'timeSeriesQuery':
          pulumi.Input.mapInputValue<
            TimeSeriesQueryResponse,
            Map<String, dynamic>
          >(timeSeriesQuery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      breakdowns: pulumi.decodeInput(
        map['breakdowns'],
        (value) => pulumi.decodeObjectList(value, BreakdownResponse.fromMap),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(value, DimensionResponse.fromMap),
      ),
      legendTemplate: pulumi.decodeInput(
        map['legendTemplate'],
        pulumi.decodeString,
      ),
      measures: pulumi.decodeInput(
        map['measures'],
        (value) => pulumi.decodeObjectList(value, MeasureResponse.fromMap),
      ),
      minAlignmentPeriod: pulumi.decodeInput(
        map['minAlignmentPeriod'],
        pulumi.decodeString,
      ),
      plotType: pulumi.decodeInput(map['plotType'], pulumi.decodeString),
      targetAxis: pulumi.decodeInput(map['targetAxis'], pulumi.decodeString),
      timeSeriesQuery: pulumi.decodeObjectInput(
        map['timeSeriesQuery'],
        TimeSeriesQueryResponse.fromMap,
      ),
    );
  }
}
