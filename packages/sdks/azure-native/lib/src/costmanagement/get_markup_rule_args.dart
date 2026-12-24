// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_markup_rule_args_doc}
/// Arguments for getMarkupRule.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_markup_rule_args_doc}
class const GetMarkupRuleArgs({
  /// BillingAccount ID
  required final pulumi.Input<String> billingAccountId,

  /// BillingProfile ID
  required final pulumi.Input<String> billingProfileId,

  /// Markup rule name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'billingProfileId': billingProfileId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      billingProfileId: pulumi.decodeInput(
        map['billingProfileId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
