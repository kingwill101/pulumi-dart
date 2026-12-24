// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_security_report_query_metric.dart';

/// {@template pulumi_apigee_v1_security_report_args_doc}
/// The set of arguments for SecurityReport.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_security_report_args_doc}
class const SecurityReportArgs({
  /// Delimiter used in the CSV file, if `outputFormat` is set to `csv`. Defaults to the `,` (comma) character. Supported delimiter characters include comma (`,`), pipe (`|`), and tab (`\t`).
  final pulumi.Input<String?>? csvDelimiter,

  /// A list of dimensions. https://docs.apigee.com/api-platform/analytics/analytics-reference#dimensions
  final pulumi.Input<List<String>?>? dimensions,

  /// Security Report display name which users can specify.
  final pulumi.Input<String?>? displayName,

  /// Hostname needs to be specified if query intends to run at host level. This field is only allowed when query is submitted by CreateHostSecurityReport where analytics data will be grouped by organization and hostname.
  final pulumi.Input<String?>? envgroupHostname,
  required final pulumi.Input<String> environmentId,

  /// Boolean expression that can be used to filter data. Filter expressions can be combined using AND/OR terms and should be fully parenthesized to avoid ambiguity. See Analytics metrics, dimensions, and filters reference https://docs.apigee.com/api-platform/analytics/analytics-reference for more information on the fields available to filter on. For more information on the tokens that you use to build filter expressions, see Filter expression syntax. https://docs.apigee.com/api-platform/analytics/asynch-reports-api#filter-expression-syntax
  final pulumi.Input<String?>? filter,

  /// Time unit used to group the result set. Valid values include: second, minute, hour, day, week, or month. If a query includes groupByTimeUnit, then the result is an aggregation based on the specified time unit and the resultant timestamp does not include milliseconds precision. If a query omits groupByTimeUnit, then the resultant timestamp includes milliseconds precision.
  final pulumi.Input<String?>? groupByTimeUnit,

  /// Maximum number of rows that can be returned in the result.
  final pulumi.Input<int?>? limit,

  /// A list of Metrics.
  final pulumi.Input<List<GoogleCloudApigeeV1SecurityReportQueryMetric>?>?
  metrics,

  /// Valid values include: `csv` or `json`. Defaults to `json`. Note: Configure the delimiter for CSV output using the csvDelimiter property.
  final pulumi.Input<String?>? mimeType,
  required final pulumi.Input<String> organizationId,

  /// Report Definition ID.
  final pulumi.Input<String?>? reportDefinitionId,

  /// Time range for the query. Can use the following predefined strings to specify the time range: `last60minutes` `last24hours` `last7days` Or, specify the timeRange as a structure describing start and end timestamps in the ISO format: yyyy-mm-ddThh:mm:ssZ. Example: "timeRange": { "start": "2018-07-29T00:13:00Z", "end": "2018-08-01T00:18:00Z" }
  required final pulumi.Input<dynamic> timeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvDelimiter': ?csvDelimiter,
      'dimensions': ?dimensions,
      'displayName': ?displayName,
      'envgroupHostname': ?envgroupHostname,
      'environmentId': environmentId,
      'filter': ?filter,
      'groupByTimeUnit': ?groupByTimeUnit,
      'limit': ?limit,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1SecurityReportQueryMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1SecurityReportQueryMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mimeType': ?mimeType,
      'organizationId': organizationId,
      'reportDefinitionId': ?reportDefinitionId,
      'timeRange': timeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvDelimiter: pulumi.decodeOptionalInput(
        map['csvDelimiter'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      envgroupHostname: pulumi.decodeOptionalInput(
        map['envgroupHostname'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      groupByTimeUnit: pulumi.decodeOptionalInput(
        map['groupByTimeUnit'],
        pulumi.decodeString,
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1SecurityReportQueryMetric.fromMap,
        ),
      ),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      reportDefinitionId: pulumi.decodeOptionalInput(
        map['reportDefinitionId'],
        pulumi.decodeString,
      ),
      timeRange: pulumi.decodeInput(map['timeRange'], (value) => value),
    );
  }
}
