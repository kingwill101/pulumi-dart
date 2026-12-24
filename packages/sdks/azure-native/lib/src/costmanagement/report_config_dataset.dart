// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_config_aggregation.dart';
import 'report_config_dataset_configuration.dart';
import 'report_config_filter.dart';
import 'report_config_grouping.dart';
import 'report_config_sorting.dart';

/// The definition of data present in the report.
class const ReportConfigDataset({
  /// Dictionary of aggregation expression to use in the report. The key of each item in the dictionary is the alias for the aggregated column. Report can have up to 2 aggregation clauses.
  final pulumi.Input<Map<String, ReportConfigAggregation>?>? aggregation,

  /// Has configuration information for the data in the report. The configuration will be ignored if aggregation and grouping are provided.
  final pulumi.Input<ReportConfigDatasetConfiguration?>? configuration,

  /// Has filter expression to use in the report.
  final pulumi.Input<ReportConfigFilter?>? filter,

  /// The granularity of rows in the report.
  final pulumi.Input<dynamic>? granularity,

  /// Array of group by expression to use in the report. Report can have up to 2 group by clauses.
  final pulumi.Input<List<ReportConfigGrouping>?>? grouping,

  /// Array of order by expression to use in the report.
  final pulumi.Input<List<ReportConfigSorting>?>? sorting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReportConfigAggregation>,
            Map<String, Map<String, dynamic>>
          >(
            aggregation,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReportConfigAggregation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigDatasetConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'granularity': ?granularity,
      'grouping':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigGrouping>,
            List<Map<String, dynamic>>
          >(
            grouping,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigGrouping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorting':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigSorting>,
            List<Map<String, dynamic>>
          >(
            sorting,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigSorting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeOptionalInput(
        map['aggregation'],
        (value) =>
            pulumi.decodeObjectMap(value, ReportConfigAggregation.fromMap),
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ReportConfigDatasetConfiguration.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ReportConfigFilter.fromMap,
      ),
      granularity: pulumi.decodeOptionalInput(
        map['granularity'],
        (value) => value,
      ),
      grouping: pulumi.decodeOptionalInput(
        map['grouping'],
        (value) => pulumi.decodeObjectList(value, ReportConfigGrouping.fromMap),
      ),
      sorting: pulumi.decodeOptionalInput(
        map['sorting'],
        (value) => pulumi.decodeObjectList(value, ReportConfigSorting.fromMap),
      ),
    );
  }
}
