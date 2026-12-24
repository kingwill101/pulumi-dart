// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_account_iam_policy_get_account_iam_policy_args_doc}
/// Arguments for getAccountIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_billing_get_account_iam_policy_get_account_iam_policy_args_doc}
class const GetAccountIamPolicyArgs({
  /// The billing account id.
  required final pulumi.Input<String> billingAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'billingAccountId': billingAccountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
