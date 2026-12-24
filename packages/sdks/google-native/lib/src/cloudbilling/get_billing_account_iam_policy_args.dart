// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbilling_v1_get_billing_account_iam_policy_args_doc}
/// Arguments for getBillingAccountIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudbilling_v1_get_billing_account_iam_policy_args_doc}
class const GetBillingAccountIamPolicyArgs({
  required final pulumi.Input<String> billingAccountId,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
