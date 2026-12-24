// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation_response.dart';
import 'pick_time_series_filter_response.dart';
import 'ratio_part_response.dart';
import 'statistical_time_series_filter_response.dart';

/// A pair of time series filters that define a ratio computation. The output time series is the pair-wise division of each aligned element from the numerator and denominator time series.
class const TimeSeriesFilterRatioResponse({
  /// The denominator of the ratio.
  required final pulumi.Input<RatioPartResponse> denominator,

  /// The numerator of the ratio.
  required final pulumi.Input<RatioPartResponse> numerator,

  /// Ranking based time series filter.
  required final pulumi.Input<PickTimeSeriesFilterResponse>
  pickTimeSeriesFilter,

  /// Apply a second aggregation after the ratio is computed.
  required final pulumi.Input<AggregationResponse> secondaryAggregation,

  /// Statistics based time series filter. Note: This field is deprecated and completely ignored by the API.
  required final pulumi.Input<StatisticalTimeSeriesFilterResponse>
  statisticalTimeSeriesFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denominator':
          pulumi.Input.mapInputValue<RatioPartResponse, Map<String, dynamic>>(
            denominator,
            (value) => value.toMap(),
          ),
      'numerator':
          pulumi.Input.mapInputValue<RatioPartResponse, Map<String, dynamic>>(
            numerator,
            (value) => value.toMap(),
          ),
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
      denominator: pulumi.decodeObjectInput(
        map['denominator'],
        RatioPartResponse.fromMap,
      ),
      numerator: pulumi.decodeObjectInput(
        map['numerator'],
        RatioPartResponse.fromMap,
      ),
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
