// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_list_billing_account_invoice_sections_by_create_subscription_permission_args_doc}
/// Arguments for listBillingAccountInvoiceSectionsByCreateSubscriptionPermission.
/// {@endtemplate}
/// {@macro pulumi_billing_list_billing_account_invoice_sections_by_create_subscription_permission_args_doc}
class const ListBillingAccountInvoiceSectionsByCreateSubscriptionPermissionArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The filter query option allows clients to filter a collection of resources that are addressed by a request URL.
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'filter': ?filter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
