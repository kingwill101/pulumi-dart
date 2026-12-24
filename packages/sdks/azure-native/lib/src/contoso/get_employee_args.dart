// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contoso_get_employee_args_doc}
/// Arguments for getEmployee.
/// {@endtemplate}
/// {@macro pulumi_contoso_get_employee_args_doc}
class const GetEmployeeArgs({
  /// The name of the Employee
  required final pulumi.Input<String> employeeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'employeeName': employeeName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      employeeName: pulumi.decodeInput(
        map['employeeName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
