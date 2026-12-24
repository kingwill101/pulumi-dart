// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_config_aggregation_response.dart';
import 'report_config_dataset_configuration_response.dart';
import 'report_config_filter_response.dart';
import 'report_config_grouping_response.dart';
import 'report_config_sorting_response.dart';

/// The definition of data present in the report.
class const ReportConfigDatasetResponse({
  /// Dictionary of aggregation expression to use in the report. The key of each item in the dictionary is the alias for the aggregated column. Report can have up to 2 aggregation clauses.
  final pulumi.Input<Map<String, ReportConfigAggregationResponse>?>?
  aggregation,

  /// Has configuration information for the data in the report. The configuration will be ignored if aggregation and grouping are provided.
  final pulumi.Input<ReportConfigDatasetConfigurationResponse?>? configuration,

  /// Has filter expression to use in the report.
  final pulumi.Input<ReportConfigFilterResponse?>? filter,

  /// The granularity of rows in the report.
  final pulumi.Input<String?>? granularity,

  /// Array of group by expression to use in the report. Report can have up to 2 group by clauses.
  final pulumi.Input<List<ReportConfigGroupingResponse>?>? grouping,

  /// Array of order by expression to use in the report.
  final pulumi.Input<List<ReportConfigSortingResponse>?>? sorting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReportConfigAggregationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            aggregation,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReportConfigAggregationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigDatasetConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'granularity': ?granularity,
      'grouping':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigGroupingResponse>,
            List<Map<String, dynamic>>
          >(
            grouping,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigGroupingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorting':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigSortingResponse>,
            List<Map<String, dynamic>>
          >(
            sorting,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigSortingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeOptionalInput(
        map['aggregation'],
        (value) => pulumi.decodeObjectMap(
          value,
          ReportConfigAggregationResponse.fromMap,
        ),
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ReportConfigDatasetConfigurationResponse.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ReportConfigFilterResponse.fromMap,
      ),
      granularity: pulumi.decodeOptionalInput(
        map['granularity'],
        pulumi.decodeString,
      ),
      grouping: pulumi.decodeOptionalInput(
        map['grouping'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportConfigGroupingResponse.fromMap,
        ),
      ),
      sorting: pulumi.decodeOptionalInput(
        map['sorting'],
        (value) =>
            pulumi.decodeObjectList(value, ReportConfigSortingResponse.fromMap),
      ),
    );
  }
}
