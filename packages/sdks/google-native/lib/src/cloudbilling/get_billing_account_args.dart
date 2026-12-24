// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbilling_v1_get_billing_account_args_doc}
/// Arguments for getBillingAccount.
/// {@endtemplate}
/// {@macro pulumi_cloudbilling_v1_get_billing_account_args_doc}
class const GetBillingAccountArgs({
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
