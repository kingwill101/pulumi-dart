// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbilling_v1_billing_account_args_doc}
/// The set of arguments for BillingAccount.
/// {@endtemplate}
/// {@macro pulumi_cloudbilling_v1_billing_account_args_doc}
class const BillingAccountArgs({
  /// The display name given to the billing account, such as `My Billing Account`. This name is displayed in the Google Cloud Console.
  final pulumi.Input<String?>? displayName,

  /// If this account is a [subaccount](https://cloud.google.com/billing/docs/concepts), then this will be the resource name of the parent billing account that it is being resold through. Otherwise this will be empty.
  final pulumi.Input<String?>? masterBillingAccount,

  /// Optional. The parent to create a billing account from. Format: - organizations/{organization_id} eg organizations/12345678 - billingAccounts/{billing_account_id} eg `billingAccounts/012345-567890-ABCDEF`
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'masterBillingAccount': ?masterBillingAccount,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      masterBillingAccount: pulumi.decodeOptionalInput(
        map['masterBillingAccount'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
