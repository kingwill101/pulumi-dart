// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_mca_account_scope_get_mca_account_scope_args_doc}
/// Arguments for getMcaAccountScope.
/// {@endtemplate}
/// {@macro pulumi_billing_get_mca_account_scope_get_mca_account_scope_args_doc}
class const GetMcaAccountScopeArgs({
  /// The Billing Account Name of the MCA account.
  required final pulumi.Input<String> billingAccountName,

  /// The Billing Profile Name in the above Billing Account.
  required final pulumi.Input<String> billingProfileName,

  /// The Invoice Section Name in the above Billing Profile.
  required final pulumi.Input<String> invoiceSectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingProfileName': billingProfileName,
      'invoiceSectionName': invoiceSectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingProfileName: pulumi.decodeInput(
        map['billingProfileName'],
        pulumi.decodeString,
      ),
      invoiceSectionName: pulumi.decodeInput(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
