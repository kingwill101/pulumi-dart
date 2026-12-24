// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_report_by_department_args_doc}
/// Arguments for getReportByDepartment.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_report_by_department_args_doc}
class const GetReportByDepartmentArgs({
  /// Department ID
  required final pulumi.Input<String> departmentId,

  /// Report Name.
  required final pulumi.Input<String> reportName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'departmentId': departmentId,
      'reportName': reportName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      departmentId: pulumi.decodeInput(
        map['departmentId'],
        pulumi.decodeString,
      ),
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
    );
  }
}
