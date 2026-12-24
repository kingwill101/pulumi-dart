// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_billing_role_assignment_by_department_args_doc}
/// Arguments for getBillingRoleAssignmentByDepartment.
/// {@endtemplate}
/// {@macro pulumi_billing_get_billing_role_assignment_by_department_args_doc}
class const GetBillingRoleAssignmentByDepartmentArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The ID that uniquely identifies a role assignment.
  required final pulumi.Input<String> billingRoleAssignmentName,

  /// The name of the department.
  required final pulumi.Input<String> departmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingRoleAssignmentName': billingRoleAssignmentName,
      'departmentName': departmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingRoleAssignmentName: pulumi.decodeInput(
        map['billingRoleAssignmentName'],
        pulumi.decodeString,
      ),
      departmentName: pulumi.decodeInput(
        map['departmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
