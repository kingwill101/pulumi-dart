// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation.dart';
import 'pick_time_series_filter.dart';
import 'statistical_time_series_filter.dart';

/// A filter that defines a subset of time series data that is displayed in a widget. Time series data is fetched using the ListTimeSeries (https://cloud.google.com/monitoring/api/ref_v3/rest/v3/projects.timeSeries/list) method.
class const TimeSeriesFilter({
  /// By default, the raw time series data is returned. Use this field to combine multiple time series for different views of the data.
  final pulumi.Input<Aggregation?>? aggregation,

  /// The monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) that identifies the metric types, resources, and projects to query.
  required final pulumi.Input<String> filter,

  /// Ranking based time series filter.
  final pulumi.Input<PickTimeSeriesFilter?>? pickTimeSeriesFilter,

  /// Apply a second aggregation after aggregation is applied.
  final pulumi.Input<Aggregation?>? secondaryAggregation,

  /// Statistics based time series filter. Note: This field is deprecated and completely ignored by the API.
  final pulumi.Input<StatisticalTimeSeriesFilter?>? statisticalTimeSeriesFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          ?pulumi.Input.mapOptionalInputValue<
            Aggregation,
            Map<String, dynamic>
          >(aggregation, (value) => value.toMap()),
      'filter': filter,
      'pickTimeSeriesFilter':
          ?pulumi.Input.mapOptionalInputValue<
            PickTimeSeriesFilter,
            Map<String, dynamic>
          >(pickTimeSeriesFilter, (value) => value.toMap()),
      'secondaryAggregation':
          ?pulumi.Input.mapOptionalInputValue<
            Aggregation,
            Map<String, dynamic>
          >(secondaryAggregation, (value) => value.toMap()),
      'statisticalTimeSeriesFilter':
          ?pulumi.Input.mapOptionalInputValue<
            StatisticalTimeSeriesFilter,
            Map<String, dynamic>
          >(statisticalTimeSeriesFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeOptionalObjectInput(
        map['aggregation'],
        Aggregation.fromMap,
      ),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      pickTimeSeriesFilter: pulumi.decodeOptionalObjectInput(
        map['pickTimeSeriesFilter'],
        PickTimeSeriesFilter.fromMap,
      ),
      secondaryAggregation: pulumi.decodeOptionalObjectInput(
        map['secondaryAggregation'],
        Aggregation.fromMap,
      ),
      statisticalTimeSeriesFilter: pulumi.decodeOptionalObjectInput(
        map['statisticalTimeSeriesFilter'],
        StatisticalTimeSeriesFilter.fromMap,
      ),
    );
  }
}
