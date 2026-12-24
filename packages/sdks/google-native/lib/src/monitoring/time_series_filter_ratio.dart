// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation.dart';
import 'pick_time_series_filter.dart';
import 'ratio_part.dart';
import 'statistical_time_series_filter.dart';

/// A pair of time series filters that define a ratio computation. The output time series is the pair-wise division of each aligned element from the numerator and denominator time series.
class const TimeSeriesFilterRatio({
  /// The denominator of the ratio.
  final pulumi.Input<RatioPart?>? denominator,

  /// The numerator of the ratio.
  final pulumi.Input<RatioPart?>? numerator,

  /// Ranking based time series filter.
  final pulumi.Input<PickTimeSeriesFilter?>? pickTimeSeriesFilter,

  /// Apply a second aggregation after the ratio is computed.
  final pulumi.Input<Aggregation?>? secondaryAggregation,

  /// Statistics based time series filter. Note: This field is deprecated and completely ignored by the API.
  final pulumi.Input<StatisticalTimeSeriesFilter?>? statisticalTimeSeriesFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denominator':
          ?pulumi.Input.mapOptionalInputValue<RatioPart, Map<String, dynamic>>(
            denominator,
            (value) => value.toMap(),
          ),
      'numerator':
          ?pulumi.Input.mapOptionalInputValue<RatioPart, Map<String, dynamic>>(
            numerator,
            (value) => value.toMap(),
          ),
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
      denominator: pulumi.decodeOptionalObjectInput(
        map['denominator'],
        RatioPart.fromMap,
      ),
      numerator: pulumi.decodeOptionalObjectInput(
        map['numerator'],
        RatioPart.fromMap,
      ),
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
