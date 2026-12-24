// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_plan_report_delivery_channel.dart';
import 'report_plan_report_setting.dart';

/// {@template pulumi_backup_report_plan_report_plan_args_doc}
/// The set of arguments for ReportPlan.
/// {@endtemplate}
/// {@macro pulumi_backup_report_plan_report_plan_args_doc}
class const ReportPlanArgs({
  /// Description of the report plan with a maximum of 1,024 characters.
  final pulumi.Input<String?>? description,

  /// Unique name of the report plan. The name must be between 1 and 256 characters, starting with a letter, and consisting of letters, numbers, and underscores.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Object that contains information about where and how to deliver your reports, specifically your Amazon S3 bucket name, S3 key prefix, and the formats of your reports. Detailed below.
  required final pulumi.Input<ReportPlanReportDeliveryChannel>
  reportDeliveryChannel,

  /// Object that identifies the report template for the report. Reports are built using a report template. Detailed below.
  required final pulumi.Input<ReportPlanReportSetting> reportSetting,

  /// Metadata that you can assign to help organize the report plans you create. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'reportDeliveryChannel':
          pulumi.Input.mapInputValue<
            ReportPlanReportDeliveryChannel,
            Map<String, dynamic>
          >(reportDeliveryChannel, (value) => value.toMap()),
      'reportSetting':
          pulumi.Input.mapInputValue<
            ReportPlanReportSetting,
            Map<String, dynamic>
          >(reportSetting, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reportDeliveryChannel: pulumi.decodeObjectInput(
        map['reportDeliveryChannel'],
        ReportPlanReportDeliveryChannel.fromMap,
      ),
      reportSetting: pulumi.decodeObjectInput(
        map['reportSetting'],
        ReportPlanReportSetting.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
