// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_active_receipt_rule_set_active_receipt_rule_set_args_doc}
/// The set of arguments for ActiveReceiptRuleSet.
/// {@endtemplate}
/// {@macro pulumi_ses_active_receipt_rule_set_active_receipt_rule_set_args_doc}
class const ActiveReceiptRuleSetArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the rule set
  required final pulumi.Input<String> ruleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'ruleSetName': ruleSetName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleSetName: pulumi.decodeInput(map['ruleSetName'], pulumi.decodeString),
    );
  }
}
