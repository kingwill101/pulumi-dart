// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_table_entry_policy_rule.dart';

/// {@template pulumi_ec2transitgateway_policy_table_entry_policy_table_entry_args_doc}
/// The set of arguments for PolicyTableEntry.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_policy_table_entry_policy_table_entry_args_doc}
class const PolicyTableEntryArgs({
  /// Matching criteria for the policy table entry. See below.
  final pulumi.Input<PolicyTableEntryPolicyRule?>? policyRule,

  /// Rule number for this entry. Changing this value forces a new resource. Lower numbers are evaluated first and take precedence. Enter an integer from 1 to 50,000. Leave gaps between numbers (for example, 100, 110, 120) so you can insert rules later without renumbering.
  required final pulumi.Input<String> policyRuleNumber,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the transit gateway route table to use for traffic matching this rule.
  required final pulumi.Input<String> targetRouteTableId,

  /// EC2 Transit Gateway Policy Table identifier.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> transitGatewayPolicyTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyRule':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyTableEntryPolicyRule,
            Map<String, dynamic>
          >(policyRule, (value) => value.toMap()),
      'policyRuleNumber': policyRuleNumber,
      'region': ?region,
      'targetRouteTableId': targetRouteTableId,
      'transitGatewayPolicyTableId': transitGatewayPolicyTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyRule: pulumi.decodeOptionalObjectInput(
        map['policyRule'],
        PolicyTableEntryPolicyRule.fromMap,
      ),
      policyRuleNumber: pulumi.decodeInput(
        map['policyRuleNumber'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetRouteTableId: pulumi.decodeInput(
        map['targetRouteTableId'],
        pulumi.decodeString,
      ),
      transitGatewayPolicyTableId: pulumi.decodeInput(
        map['transitGatewayPolicyTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
