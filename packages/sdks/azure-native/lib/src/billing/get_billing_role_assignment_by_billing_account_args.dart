// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_billing_role_assignment_by_billing_account_args_doc}
/// Arguments for getBillingRoleAssignmentByBillingAccount.
/// {@endtemplate}
/// {@macro pulumi_billing_get_billing_role_assignment_by_billing_account_args_doc}
class const GetBillingRoleAssignmentByBillingAccountArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The ID that uniquely identifies a role assignment.
  required final pulumi.Input<String> billingRoleAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingRoleAssignmentName': billingRoleAssignmentName,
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
    );
  }
}
