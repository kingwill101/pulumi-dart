// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_custom_report_metric.dart';
import 'google_cloud_apigee_v1_report_property.dart';

/// {@template pulumi_apigee_v1_report_args_doc}
/// The set of arguments for Report.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_report_args_doc}
class const ReportArgs({
  /// This field contains the chart type for the report
  final pulumi.Input<String?>? chartType,

  /// Legacy field: not used. This field contains a list of comments associated with custom report
  final pulumi.Input<List<String>?>? comments,

  /// This contains the list of dimensions for the report
  final pulumi.Input<List<String>?>? dimensions,

  /// This is the display name for the report
  final pulumi.Input<String?>? displayName,

  /// This field contains the filter expression
  final pulumi.Input<String?>? filter,

  /// Legacy field: not used. Contains the from time for the report
  final pulumi.Input<String?>? fromTime,

  /// Legacy field: not used This field contains the limit for the result retrieved
  final pulumi.Input<String?>? limit,

  /// This contains the list of metrics
  required final pulumi.Input<List<GoogleCloudApigeeV1CustomReportMetric>>
  metrics,

  /// Unique identifier for the report T his is a legacy field used to encode custom report unique id
  final pulumi.Input<String?>? name,

  /// Legacy field: not used. This field contains the offset for the data
  final pulumi.Input<String?>? offset,
  required final pulumi.Input<String> organizationId,

  /// This field contains report properties such as ui metadata etc.
  final pulumi.Input<List<GoogleCloudApigeeV1ReportProperty>?>? properties,

  /// Legacy field: not used much. Contains the list of sort by columns
  final pulumi.Input<List<String>?>? sortByCols,

  /// Legacy field: not used much. Contains the sort order for the sort columns
  final pulumi.Input<String?>? sortOrder,

  /// Legacy field: not used. This field contains a list of tags associated with custom report
  final pulumi.Input<List<String>?>? tags,

  /// This field contains the time unit of aggregation for the report
  final pulumi.Input<String?>? timeUnit,

  /// Legacy field: not used. Contains the end time for the report
  final pulumi.Input<String?>? toTime,

  /// Legacy field: not used. This field contains the top k parameter value for restricting the result
  final pulumi.Input<String?>? topk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartType': ?chartType,
      'comments': ?comments,
      'dimensions': ?dimensions,
      'displayName': ?displayName,
      'filter': ?filter,
      'fromTime': ?fromTime,
      'limit': ?limit,
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1CustomReportMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1CustomReportMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'offset': ?offset,
      'organizationId': organizationId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1ReportProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1ReportProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      chartType: pulumi.decodeOptionalInput(
        map['chartType'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      fromTime: pulumi.decodeOptionalInput(
        map['fromTime'],
        pulumi.decodeString,
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeString),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1CustomReportMetric.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1ReportProperty.fromMap,
        ),
      ),
      sortByCols: pulumi.decodeOptionalInput(
        map['sortByCols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sortOrder: pulumi.decodeOptionalInput(
        map['sortOrder'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeUnit: pulumi.decodeOptionalInput(
        map['timeUnit'],
        pulumi.decodeString,
      ),
      toTime: pulumi.decodeOptionalInput(map['toTime'], pulumi.decodeString),
      topk: pulumi.decodeOptionalInput(map['topk'], pulumi.decodeString),
    );
  }
}
