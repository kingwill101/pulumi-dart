// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_billing_role_assignment_by_enrollment_account_args_doc}
/// Arguments for getBillingRoleAssignmentByEnrollmentAccount.
/// {@endtemplate}
/// {@macro pulumi_billing_get_billing_role_assignment_by_enrollment_account_args_doc}
class const GetBillingRoleAssignmentByEnrollmentAccountArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The ID that uniquely identifies a role assignment.
  required final pulumi.Input<String> billingRoleAssignmentName,

  /// The name of the enrollment account.
  required final pulumi.Input<String> enrollmentAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingRoleAssignmentName': billingRoleAssignmentName,
      'enrollmentAccountName': enrollmentAccountName,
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
      enrollmentAccountName: pulumi.decodeInput(
        map['enrollmentAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
