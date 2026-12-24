// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_display_options_response.dart';
import 'time_series_query_response.dart';

/// Groups a time series query definition with table options.
class const TableDataSetResponse({
  /// Optional. The lower bound on data point frequency for this data set, implemented by specifying the minimum alignment period to use in a time series query For example, if the data is published once every 10 minutes, the min_alignment_period should be at least 10 minutes. It would not make sense to fetch and align data at one minute intervals.
  required final pulumi.Input<String> minAlignmentPeriod,

  /// Optional. Table display options for configuring how the table is rendered.
  required final pulumi.Input<TableDisplayOptionsResponse> tableDisplayOptions,

  /// Optional. A template string for naming TimeSeries in the resulting data set. This should be a string with interpolations of the form ${label_name}, which will resolve to the label's value i.e. "${resource.labels.project_id}."
  required final pulumi.Input<String> tableTemplate,

  /// Fields for querying time series data from the Stackdriver metrics API.
  required final pulumi.Input<TimeSeriesQueryResponse> timeSeriesQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minAlignmentPeriod': minAlignmentPeriod,
      'tableDisplayOptions':
          pulumi.Input.mapInputValue<
            TableDisplayOptionsResponse,
            Map<String, dynamic>
          >(tableDisplayOptions, (value) => value.toMap()),
      'tableTemplate': tableTemplate,
      'timeSeriesQuery':
          pulumi.Input.mapInputValue<
            TimeSeriesQueryResponse,
            Map<String, dynamic>
          >(timeSeriesQuery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minAlignmentPeriod: pulumi.decodeInput(
        map['minAlignmentPeriod'],
        pulumi.decodeString,
      ),
      tableDisplayOptions: pulumi.decodeObjectInput(
        map['tableDisplayOptions'],
        TableDisplayOptionsResponse.fromMap,
      ),
      tableTemplate: pulumi.decodeInput(
        map['tableTemplate'],
        pulumi.decodeString,
      ),
      timeSeriesQuery: pulumi.decodeObjectInput(
        map['timeSeriesQuery'],
        TimeSeriesQueryResponse.fromMap,
      ),
    );
  }
}
