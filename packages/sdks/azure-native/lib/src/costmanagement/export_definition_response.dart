// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_dataset_response.dart';
import 'export_time_period_response.dart';

/// The definition of an export.
class const ExportDefinitionResponse({
  /// The definition for data in the export.
  final pulumi.Input<ExportDatasetResponse?>? dataSet,

  /// Has time period for pulling data for the export.
  final pulumi.Input<ExportTimePeriodResponse?>? timePeriod,

  /// The time frame for pulling data for the export. If custom, then a specific time period must be provided.
  required final pulumi.Input<String> timeframe,

  /// The type of the export. Note that 'Usage' is equivalent to 'ActualCost' and is applicable to exports that do not yet provide data for charges or amortization for service reservations.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSet':
          ?pulumi.Input.mapOptionalInputValue<
            ExportDatasetResponse,
            Map<String, dynamic>
          >(dataSet, (value) => value.toMap()),
      'timePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            ExportTimePeriodResponse,
            Map<String, dynamic>
          >(timePeriod, (value) => value.toMap()),
      'timeframe': timeframe,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSet: pulumi.decodeOptionalObjectInput(
        map['dataSet'],
        ExportDatasetResponse.fromMap,
      ),
      timePeriod: pulumi.decodeOptionalObjectInput(
        map['timePeriod'],
        ExportTimePeriodResponse.fromMap,
      ),
      timeframe: pulumi.decodeInput(map['timeframe'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
