// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_aggregation_response.dart';
import 'report_dataset_configuration_response.dart';
import 'report_filter_response.dart';
import 'report_grouping_response.dart';

/// The definition of data present in the report.
class const ReportDatasetResponse({
  /// Dictionary of aggregation expression to use in the report. The key of each item in the dictionary is the alias for the aggregated column. Report can have up to 2 aggregation clauses.
  final pulumi.Input<Map<String, ReportAggregationResponse>?>? aggregation,

  /// Has configuration information for the data in the report. The configuration will be ignored if aggregation and grouping are provided.
  final pulumi.Input<ReportDatasetConfigurationResponse?>? configuration,

  /// Has filter expression to use in the report.
  final pulumi.Input<ReportFilterResponse?>? filter,

  /// The granularity of rows in the report.
  final pulumi.Input<String?>? granularity,

  /// Array of group by expression to use in the report. Report can have up to 2 group by clauses.
  final pulumi.Input<List<ReportGroupingResponse>?>? grouping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReportAggregationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            aggregation,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReportAggregationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ReportDatasetConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ReportFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'granularity': ?granularity,
      'grouping':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportGroupingResponse>,
            List<Map<String, dynamic>>
          >(
            grouping,
            (value) =>
                pulumi.Input.encodeList<
                  ReportGroupingResponse,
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
            pulumi.decodeObjectMap(value, ReportAggregationResponse.fromMap),
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ReportDatasetConfigurationResponse.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ReportFilterResponse.fromMap,
      ),
      granularity: pulumi.decodeOptionalInput(
        map['granularity'],
        pulumi.decodeString,
      ),
      grouping: pulumi.decodeOptionalInput(
        map['grouping'],
        (value) =>
            pulumi.decodeObjectList(value, ReportGroupingResponse.fromMap),
      ),
    );
  }
}
