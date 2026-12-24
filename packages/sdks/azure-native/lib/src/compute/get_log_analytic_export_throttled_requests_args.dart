// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_log_analytic_export_throttled_requests_args_doc}
/// Arguments for getLogAnalyticExportThrottledRequests.
/// {@endtemplate}
/// {@macro pulumi_compute_get_log_analytic_export_throttled_requests_args_doc}
class const GetLogAnalyticExportThrottledRequestsArgs({
  /// SAS Uri of the logging blob container to which LogAnalytics Api writes output logs to.
  required final pulumi.Input<String> blobContainerSasUri,

  /// From time of the query
  required final pulumi.Input<String> fromTime,

  /// Group query result by Client Application ID.
  final pulumi.Input<bool?>? groupByClientApplicationId,

  /// Group query result by Operation Name.
  final pulumi.Input<bool?>? groupByOperationName,

  /// Group query result by Resource Name.
  final pulumi.Input<bool?>? groupByResourceName,

  /// Group query result by Throttle Policy applied.
  final pulumi.Input<bool?>? groupByThrottlePolicy,

  /// Group query result by User Agent.
  final pulumi.Input<bool?>? groupByUserAgent,

  /// The name of Azure region.
  required final pulumi.Input<String> location,

  /// To time of the query
  required final pulumi.Input<String> toTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerSasUri': blobContainerSasUri,
      'fromTime': fromTime,
      'groupByClientApplicationId': ?groupByClientApplicationId,
      'groupByOperationName': ?groupByOperationName,
      'groupByResourceName': ?groupByResourceName,
      'groupByThrottlePolicy': ?groupByThrottlePolicy,
      'groupByUserAgent': ?groupByUserAgent,
      'location': location,
      'toTime': toTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerSasUri: pulumi.decodeInput(
        map['blobContainerSasUri'],
        pulumi.decodeString,
      ),
      fromTime: pulumi.decodeInput(map['fromTime'], pulumi.decodeString),
      groupByClientApplicationId: pulumi.decodeOptionalInput(
        map['groupByClientApplicationId'],
        pulumi.decodeBool,
      ),
      groupByOperationName: pulumi.decodeOptionalInput(
        map['groupByOperationName'],
        pulumi.decodeBool,
      ),
      groupByResourceName: pulumi.decodeOptionalInput(
        map['groupByResourceName'],
        pulumi.decodeBool,
      ),
      groupByThrottlePolicy: pulumi.decodeOptionalInput(
        map['groupByThrottlePolicy'],
        pulumi.decodeBool,
      ),
      groupByUserAgent: pulumi.decodeOptionalInput(
        map['groupByUserAgent'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      toTime: pulumi.decodeInput(map['toTime'], pulumi.decodeString),
    );
  }
}
