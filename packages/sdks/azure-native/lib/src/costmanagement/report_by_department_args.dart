// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_definition.dart';
import 'report_delivery_info.dart';
import 'report_schedule.dart';

/// {@template pulumi_costmanagement_report_by_department_args_doc}
/// The set of arguments for ReportByDepartment.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_report_by_department_args_doc}
class const ReportByDepartmentArgs({
  /// Has definition for the report.
  required final pulumi.Input<ReportDefinition> definition,

  /// Has delivery information for the report.
  required final pulumi.Input<ReportDeliveryInfo> deliveryInfo,

  /// Department ID
  required final pulumi.Input<String> departmentId,

  /// The format of the report being delivered.
  final pulumi.Input<dynamic>? format,

  /// Report Name.
  final pulumi.Input<String?>? reportName,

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
      'departmentId': departmentId,
      'format': ?format,
      'reportName': ?reportName,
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
      departmentId: pulumi.decodeInput(
        map['departmentId'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      reportName: pulumi.decodeOptionalInput(
        map['reportName'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ReportSchedule.fromMap,
      ),
    );
  }
}
