// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_dataset_response.dart';
import 'report_time_period_response.dart';

/// The definition of a report.
class const ReportDefinitionResponse({
  /// Has definition for data in this report.
  final pulumi.Input<ReportDatasetResponse?>? dataset,

  /// Has time period for pulling data for the report.
  final pulumi.Input<ReportTimePeriodResponse?>? timePeriod,

  /// The time frame for pulling data for the report. If custom, then a specific time period must be provided.
  required final pulumi.Input<String> timeframe,

  /// The type of the report.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            ReportDatasetResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'timePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ReportTimePeriodResponse,
            Map<String, dynamic>
          >(timePeriod, (value) => value.toMap()),
      'timeframe': timeframe,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        ReportDatasetResponse.fromMap,
      ),
      timePeriod: pulumi.decodeOptionalObjectInput(
        map['timePeriod'],
        ReportTimePeriodResponse.fromMap,
      ),
      timeframe: pulumi.decodeInput(map['timeframe'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
