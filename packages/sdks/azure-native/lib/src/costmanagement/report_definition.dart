// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_dataset.dart';
import 'report_time_period.dart';

/// The definition of a report.
class const ReportDefinition({
  /// Has definition for data in this report.
  final pulumi.Input<ReportDataset?>? dataset,

  /// Has time period for pulling data for the report.
  final pulumi.Input<ReportTimePeriod?>? timePeriod,

  /// The time frame for pulling data for the report. If custom, then a specific time period must be provided.
  required final pulumi.Input<dynamic> timeframe,

  /// The type of the report.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            ReportDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'timePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ReportTimePeriod,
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
        ReportDataset.fromMap,
      ),
      timePeriod: pulumi.decodeOptionalObjectInput(
        map['timePeriod'],
        ReportTimePeriod.fromMap,
      ),
      timeframe: pulumi.decodeInput(map['timeframe'], (value) => value),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
