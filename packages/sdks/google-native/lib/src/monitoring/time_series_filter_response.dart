// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation_response.dart';
import 'pick_time_series_filter_response.dart';
import 'statistical_time_series_filter_response.dart';

/// A filter that defines a subset of time series data that is displayed in a widget. Time series data is fetched using the ListTimeSeries (https://cloud.google.com/monitoring/api/ref_v3/rest/v3/projects.timeSeries/list) method.
class const TimeSeriesFilterResponse({
  /// By default, the raw time series data is returned. Use this field to combine multiple time series for different views of the data.
  required final pulumi.Input<AggregationResponse> aggregation,

  /// The monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) that identifies the metric types, resources, and projects to query.
  required final pulumi.Input<String> filter,

  /// Ranking based time series filter.
  required final pulumi.Input<PickTimeSeriesFilterResponse>
  pickTimeSeriesFilter,

  /// Apply a second aggregation after aggregation is applied.
  required final pulumi.Input<AggregationResponse> secondaryAggregation,

  /// Statistics based time series filter. Note: This field is deprecated and completely ignored by the API.
  required final pulumi.Input<StatisticalTimeSeriesFilterResponse>
  statisticalTimeSeriesFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          pulumi.Input.mapInputValue<AggregationResponse, Map<String, dynamic>>(
            aggregation,
            (value) => value.toMap(),
          ),
      'filter': filter,
      'pickTimeSeriesFilter':
          pulumi.Input.mapInputValue<
            PickTimeSeriesFilterResponse,
            Map<String, dynamic>
          >(pickTimeSeriesFilter, (value) => value.toMap()),
      'secondaryAggregation':
          pulumi.Input.mapInputValue<AggregationResponse, Map<String, dynamic>>(
            secondaryAggregation,
            (value) => value.toMap(),
          ),
      'statisticalTimeSeriesFilter':
          pulumi.Input.mapInputValue<
            StatisticalTimeSeriesFilterResponse,
            Map<String, dynamic>
          >(statisticalTimeSeriesFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeObjectInput(
        map['aggregation'],
        AggregationResponse.fromMap,
      ),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      pickTimeSeriesFilter: pulumi.decodeObjectInput(
        map['pickTimeSeriesFilter'],
        PickTimeSeriesFilterResponse.fromMap,
      ),
      secondaryAggregation: pulumi.decodeObjectInput(
        map['secondaryAggregation'],
        AggregationResponse.fromMap,
      ),
      statisticalTimeSeriesFilter: pulumi.decodeObjectInput(
        map['statisticalTimeSeriesFilter'],
        StatisticalTimeSeriesFilterResponse.fromMap,
      ),
    );
  }
}
