// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_definition.dart';
import 'report_delivery_info.dart';
import 'report_schedule.dart';

/// {@template pulumi_costmanagement_report_by_resource_group_name_args_doc}
/// The set of arguments for ReportByResourceGroupName.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_report_by_resource_group_name_args_doc}
class const ReportByResourceGroupNameArgs({
  /// Has definition for the report.
  required final pulumi.Input<ReportDefinition> definition,

  /// Has delivery information for the report.
  required final pulumi.Input<ReportDeliveryInfo> deliveryInfo,

  /// The format of the report being delivered.
  final pulumi.Input<dynamic>? format,

  /// Report Name.
  final pulumi.Input<String?>? reportName,

  /// Azure Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Has schedule information for the report.
  final pulumi.Input<ReportSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<ReportDefinition, Map<String, dynamic>>(
            definition,
            (value) => value.toMap(),
          ),
      'deliveryInfo':
          pulumi.Input.mapInputValue<ReportDeliveryInfo, Map<String, dynamic>>(
            deliveryInfo,
            (value) => value.toMap(),
          ),
      'format': ?format,
      'reportName': ?reportName,
      'resourceGroupName': resourceGroupName,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ReportSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        ReportDefinition.fromMap,
      ),
      deliveryInfo: pulumi.decodeObjectInput(
        map['deliveryInfo'],
        ReportDeliveryInfo.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      reportName: pulumi.decodeOptionalInput(
        map['reportName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ReportSchedule.fromMap,
      ),
    );
  }
}
