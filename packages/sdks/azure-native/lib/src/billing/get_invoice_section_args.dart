// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_invoice_section_args_doc}
/// Arguments for getInvoiceSection.
/// {@endtemplate}
/// {@macro pulumi_billing_get_invoice_section_args_doc}
class const GetInvoiceSectionArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The ID that uniquely identifies a billing profile.
  required final pulumi.Input<String> billingProfileName,

  /// The ID that uniquely identifies an invoice section.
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
