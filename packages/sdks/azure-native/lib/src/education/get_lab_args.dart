// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_education_get_lab_args_doc}
/// Arguments for getLab.
/// {@endtemplate}
/// {@macro pulumi_education_get_lab_args_doc}
class const GetLabArgs({
  /// The name of the billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The name of the billing profile.
  required final pulumi.Input<String> billingProfileName,

  /// May be used to include budget information.
  final pulumi.Input<bool?>? includeBudget,

  /// The name of the invoice section.
  required final pulumi.Input<String> invoiceSectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingProfileName': billingProfileName,
      'includeBudget': ?includeBudget,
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
      includeBudget: pulumi.decodeOptionalInput(
        map['includeBudget'],
        pulumi.decodeBool,
      ),
      invoiceSectionName: pulumi.decodeInput(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
