// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_billing_account_exclusion_args_doc}
/// Arguments for getBillingAccountExclusion.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_billing_account_exclusion_args_doc}
class const GetBillingAccountExclusionArgs({
  required final pulumi.Input<String> billingAccountId,
  required final pulumi.Input<String> exclusionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'exclusionId': exclusionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      exclusionId: pulumi.decodeInput(map['exclusionId'], pulumi.decodeString),
    );
  }
}
