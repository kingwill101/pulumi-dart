// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingbenefits_get_conditional_credit_args_doc}
/// Arguments for getConditionalCredit.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_get_conditional_credit_args_doc}
class const GetConditionalCreditArgs({
  /// Name of the conditional credit
  required final pulumi.Input<String> conditionalCreditName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalCreditName': conditionalCreditName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalCreditName: pulumi.decodeInput(
        map['conditionalCreditName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
