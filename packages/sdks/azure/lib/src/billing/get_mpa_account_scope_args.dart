// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_mpa_account_scope_get_mpa_account_scope_args_doc}
/// Arguments for getMpaAccountScope.
/// {@endtemplate}
/// {@macro pulumi_billing_get_mpa_account_scope_get_mpa_account_scope_args_doc}
class const GetMpaAccountScopeArgs({
  /// The Billing Account Name of the MPA account.
  required final pulumi.Input<String> billingAccountName,

  /// The Customer Name in the above Billing Account.
  required final pulumi.Input<String> customerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'customerName': customerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      customerName: pulumi.decodeInput(
        map['customerName'],
        pulumi.decodeString,
      ),
    );
  }
}
