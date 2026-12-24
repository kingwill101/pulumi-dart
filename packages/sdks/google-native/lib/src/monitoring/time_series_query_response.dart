// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ops_analytics_query_response.dart';
import 'time_series_filter_ratio_response.dart';
import 'time_series_filter_response.dart';

/// TimeSeriesQuery collects the set of supported methods for querying time series data from the Stackdriver metrics API.
class const TimeSeriesQueryResponse({
  /// Preview: A query used to fetch a time series, category series, or numeric series with SQL. This is a preview feature and may be subject to change before final release.
  required final pulumi.Input<OpsAnalyticsQueryResponse> opsAnalyticsQuery,

  /// Optional. If set, Cloud Monitoring will treat the full query duration as the alignment period so that there will be only 1 output value.*Note: This could override the configured alignment period except for the cases where a series of data points are expected, like - XyChart - Scorecard's spark chart
  required final pulumi.Input<bool> outputFullDuration,

  /// A query used to fetch time series with PromQL.
  required final pulumi.Input<String> prometheusQuery,

  /// Filter parameters to fetch time series.
  required final pulumi.Input<TimeSeriesFilterResponse> timeSeriesFilter,

  /// Parameters to fetch a ratio between two time series filters.
  required final pulumi.Input<TimeSeriesFilterRatioResponse>
  timeSeriesFilterRatio,

  /// A query used to fetch time series with MQL.
  required final pulumi.Input<String> timeSeriesQueryLanguage,

  /// The unit of data contained in fetched time series. If non-empty, this unit will override any unit that accompanies fetched data. The format is the same as the unit (https://cloud.google.com/monitoring/api/ref_v3/rest/v3/projects.metricDescriptors) field in MetricDescriptor.
  required final pulumi.Input<String> unitOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'opsAnalyticsQuery':
          pulumi.Input.mapInputValue<
            OpsAnalyticsQueryResponse,
            Map<String, dynamic>
          >(opsAnalyticsQuery, (value) => value.toMap()),
      'outputFullDuration': outputFullDuration,
      'prometheusQuery': prometheusQuery,
      'timeSeriesFilter':
          pulumi.Input.mapInputValue<
            TimeSeriesFilterResponse,
            Map<String, dynamic>
          >(timeSeriesFilter, (value) => value.toMap()),
      'timeSeriesFilterRatio':
          pulumi.Input.mapInputValue<
            TimeSeriesFilterRatioResponse,
            Map<String, dynamic>
          >(timeSeriesFilterRatio, (value) => value.toMap()),
      'timeSeriesQueryLanguage': timeSeriesQueryLanguage,
      'unitOverride': unitOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      opsAnalyticsQuery: pulumi.decodeObjectInput(
        map['opsAnalyticsQuery'],
        OpsAnalyticsQueryResponse.fromMap,
      ),
      outputFullDuration: pulumi.decodeInput(
        map['outputFullDuration'],
        pulumi.decodeBool,
      ),
      prometheusQuery: pulumi.decodeInput(
        map['prometheusQuery'],
        pulumi.decodeString,
      ),
      timeSeriesFilter: pulumi.decodeObjectInput(
        map['timeSeriesFilter'],
        TimeSeriesFilterResponse.fromMap,
      ),
      timeSeriesFilterRatio: pulumi.decodeObjectInput(
        map['timeSeriesFilterRatio'],
        TimeSeriesFilterRatioResponse.fromMap,
      ),
      timeSeriesQueryLanguage: pulumi.decodeInput(
        map['timeSeriesQueryLanguage'],
        pulumi.decodeString,
      ),
      unitOverride: pulumi.decodeInput(
        map['unitOverride'],
        pulumi.decodeString,
      ),
    );
  }
}
