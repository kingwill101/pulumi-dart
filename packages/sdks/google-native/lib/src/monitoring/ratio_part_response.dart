// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation_response.dart';

/// Describes a query to build the numerator or denominator of a TimeSeriesFilterRatio.
class const RatioPartResponse({
  /// By default, the raw time series data is returned. Use this field to combine multiple time series for different views of the data.
  required final pulumi.Input<AggregationResponse> aggregation,

  /// The monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) that identifies the metric types, resources, and projects to query.
  required final pulumi.Input<String> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          pulumi.Input.mapInputValue<AggregationResponse, Map<String, dynamic>>(
            aggregation,
            (value) => value.toMap(),
          ),
      'filter': filter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeObjectInput(
        map['aggregation'],
        AggregationResponse.fromMap,
      ),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
    );
  }
}
