// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_custom_report_metric_response.dart';
import 'google_cloud_apigee_v1_report_property_response.dart';

/// Result data returned by getReport.
class const GetReportResult({
  /// This field contains the chart type for the report
  final String? chartType,

  /// Legacy field: not used. This field contains a list of comments associated with custom report
  final List<String>? comments,

  /// Unix time when the app was created json key: createdAt
  final String? createdAt,

  /// This contains the list of dimensions for the report
  final List<String>? dimensions,

  /// This is the display name for the report
  final String? displayName,

  /// Environment name
  final String? environment,

  /// This field contains the filter expression
  final String? filter,

  /// Legacy field: not used. Contains the from time for the report
  final String? fromTime,

  /// Modified time of this entity as milliseconds since epoch. json key: lastModifiedAt
  final String? lastModifiedAt,

  /// Last viewed time of this entity as milliseconds since epoch
  final String? lastViewedAt,

  /// Legacy field: not used This field contains the limit for the result retrieved
  final String? limit,

  /// This contains the list of metrics
  final List<GoogleCloudApigeeV1CustomReportMetricResponse>? metrics,

  /// Unique identifier for the report T his is a legacy field used to encode custom report unique id
  final String? name,

  /// Legacy field: not used. This field contains the offset for the data
  final String? offset,

  /// Organization name
  final String? organization,

  /// This field contains report properties such as ui metadata etc.
  final List<GoogleCloudApigeeV1ReportPropertyResponse>? properties,

  /// Legacy field: not used much. Contains the list of sort by columns
  final List<String>? sortByCols,

  /// Legacy field: not used much. Contains the sort order for the sort columns
  final String? sortOrder,

  /// Legacy field: not used. This field contains a list of tags associated with custom report
  final List<String>? tags,

  /// This field contains the time unit of aggregation for the report
  final String? timeUnit,

  /// Legacy field: not used. Contains the end time for the report
  final String? toTime,

  /// Legacy field: not used. This field contains the top k parameter value for restricting the result
  final String? topk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartType': ?chartType,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'dimensions': ?dimensions,
      'displayName': ?displayName,
      'environment': ?environment,
      'filter': ?filter,
      'fromTime': ?fromTime,
      'lastModifiedAt': ?lastModifiedAt,
      'lastViewedAt': ?lastViewedAt,
      'limit': ?limit,
      'metrics': ?switch (metrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1CustomReportMetricResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'offset': ?offset,
      'organization': ?organization,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1ReportPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sortByCols': ?sortByCols,
      'sortOrder': ?sortOrder,
      'tags': ?tags,
      'timeUnit': ?timeUnit,
      'toTime': ?toTime,
      'topk': ?topk,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartType: pulumi.decodeOptional(map['chartType'], pulumi.decodeString),
      comments: pulumi.decodeOptional(
        map['comments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dimensions: pulumi.decodeOptional(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      fromTime: pulumi.decodeOptional(map['fromTime'], pulumi.decodeString),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      lastViewedAt: pulumi.decodeOptional(
        map['lastViewedAt'],
        pulumi.decodeString,
      ),
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeString),
      metrics: pulumi.decodeOptional(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1CustomReportMetricResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offset: pulumi.decodeOptional(map['offset'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1ReportPropertyResponse.fromMap,
        ),
      ),
      sortByCols: pulumi.decodeOptional(
        map['sortByCols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sortOrder: pulumi.decodeOptional(map['sortOrder'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeUnit: pulumi.decodeOptional(map['timeUnit'], pulumi.decodeString),
      toTime: pulumi.decodeOptional(map['toTime'], pulumi.decodeString),
      topk: pulumi.decodeOptional(map['topk'], pulumi.decodeString),
    );
  }
}
