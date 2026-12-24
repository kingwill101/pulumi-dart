// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_enrollment_account_scope_get_enrollment_account_scope_args_doc}
/// Arguments for getEnrollmentAccountScope.
/// {@endtemplate}
/// {@macro pulumi_billing_get_enrollment_account_scope_get_enrollment_account_scope_args_doc}
class const GetEnrollmentAccountScopeArgs({
  /// The Billing Account Name of the Enterprise Account.
  required final pulumi.Input<String> billingAccountName,

  /// The Enrollment Account Name in the above Enterprise Account.
  required final pulumi.Input<String> enrollmentAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'enrollmentAccountName': enrollmentAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      enrollmentAccountName: pulumi.decodeInput(
        map['enrollmentAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
