// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_report_plan_report_delivery_channel.dart';
import 'get_report_plan_report_setting.dart';

/// Result data returned by getReportPlan.
class const GetReportPlanResult({
  /// ARN of the backup report plan.
  final String? arn,

  /// Date and time that a report plan is created, in Unix format and Coordinated Universal Time (UTC).
  final String? creationTime,

  /// Deployment status of a report plan. The statuses are: `CREATE_IN_PROGRESS` | `UPDATE_IN_PROGRESS` | `DELETE_IN_PROGRESS` | `COMPLETED`.
  final String? deploymentStatus,

  /// Description of the report plan.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// Object that contains information about where and how to deliver your reports, specifically your Amazon S3 bucket name, S3 key prefix, and the formats of your reports. Detailed below.
  final List<GetReportPlanReportDeliveryChannel>? reportDeliveryChannels,

  /// Object that identifies the report template for the report. Reports are built using a report template. Detailed below.
  final List<GetReportPlanReportSetting>? reportSettings,

  /// Metadata that you can assign to help organize the report plans you create.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'deploymentStatus': ?deploymentStatus,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'reportDeliveryChannels': ?switch (reportDeliveryChannels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReportPlanReportDeliveryChannel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reportSettings': ?switch (reportSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReportPlanReportSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reportDeliveryChannels: pulumi.decodeOptional(
        map['reportDeliveryChannels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReportPlanReportDeliveryChannel.fromMap,
        ),
      ),
      reportSettings: pulumi.decodeOptional(
        map['reportSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetReportPlanReportSetting.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
