// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_rule_group_reference_rule_action_override.dart';

class const WebAclRuleGroupAssociationRuleGroupReference({
  /// ARN of the Rule Group to associate with the Web ACL.
  required final pulumi.Input<String> arn,

  /// Override actions for specific rules within the rule group. See below.
  final pulumi.Input<
    List<WebAclRuleGroupAssociationRuleGroupReferenceRuleActionOverride>?
  >?
  ruleActionOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'ruleActionOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleGroupAssociationRuleGroupReferenceRuleActionOverride
            >,
            List<Map<String, dynamic>>
          >(
            ruleActionOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleGroupAssociationRuleGroupReferenceRuleActionOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      ruleActionOverrides: pulumi.decodeOptionalInput(
        map['ruleActionOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleGroupAssociationRuleGroupReferenceRuleActionOverride
              .fromMap,
        ),
      ),
    );
  }
}
