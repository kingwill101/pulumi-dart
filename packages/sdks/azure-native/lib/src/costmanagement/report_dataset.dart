// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_aggregation.dart';
import 'report_dataset_configuration.dart';
import 'report_filter.dart';
import 'report_grouping.dart';

/// The definition of data present in the report.
class const ReportDataset({
  /// Dictionary of aggregation expression to use in the report. The key of each item in the dictionary is the alias for the aggregated column. Report can have up to 2 aggregation clauses.
  final pulumi.Input<Map<String, ReportAggregation>?>? aggregation,

  /// Has configuration information for the data in the report. The configuration will be ignored if aggregation and grouping are provided.
  final pulumi.Input<ReportDatasetConfiguration?>? configuration,

  /// Has filter expression to use in the report.
  final pulumi.Input<ReportFilter?>? filter,

  /// The granularity of rows in the report.
  final pulumi.Input<dynamic>? granularity,

  /// Array of group by expression to use in the report. Report can have up to 2 group by clauses.
  final pulumi.Input<List<ReportGrouping>?>? grouping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReportAggregation>,
            Map<String, Map<String, dynamic>>
          >(
            aggregation,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReportAggregation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ReportDatasetConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ReportFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'granularity': ?granularity,
      'grouping':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportGrouping>,
            List<Map<String, dynamic>>
          >(
            grouping,
            (value) =>
                pulumi.Input.encodeList<ReportGrouping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeOptionalInput(
        map['aggregation'],
        (value) => pulumi.decodeObjectMap(value, ReportAggregation.fromMap),
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ReportDatasetConfiguration.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ReportFilter.fromMap,
      ),
      granularity: pulumi.decodeOptionalInput(
        map['granularity'],
        (value) => value,
      ),
      grouping: pulumi.decodeOptionalInput(
        map['grouping'],
        (value) => pulumi.decodeObjectList(value, ReportGrouping.fromMap),
      ),
    );
  }
}
