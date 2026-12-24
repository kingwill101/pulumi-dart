// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_action.dart';
import 'automation_rule_criteria.dart';

/// {@template pulumi_securityhub_automation_rule_automation_rule_args_doc}
/// The set of arguments for AutomationRule.
/// {@endtemplate}
/// {@macro pulumi_securityhub_automation_rule_automation_rule_args_doc}
class const AutomationRuleArgs({
  /// A block that specifies one or more actions to update finding fields if a finding matches the conditions specified in `Criteria`. Documented below.
  required final pulumi.Input<List<AutomationRuleAction>> actions,

  /// A block that specifies a set of ASFF finding field attributes and corresponding expected values that Security Hub uses to filter findings. Documented below.
  required final pulumi.Input<AutomationRuleCriteria> criteria,

  /// The description of the rule.
  required final pulumi.Input<String> description,

  /// Specifies whether a rule is the last to be applied with respect to a finding that matches the rule criteria. Defaults to `false`.
  final pulumi.Input<bool?>? isTerminal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the rule.
  required final pulumi.Input<String> ruleName,

  /// An integer ranging from 1 to 1000 that represents the order in which the rule action is applied to findings. Security Hub applies rules with lower values for this parameter first.
  required final pulumi.Input<int> ruleOrder,

  /// Whether the rule is active after it is created.
  final pulumi.Input<String?>? ruleStatus,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<AutomationRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criteria':
          pulumi.Input.mapInputValue<
            AutomationRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': description,
      'isTerminal': ?isTerminal,
      'region': ?region,
      'ruleName': ruleName,
      'ruleOrder': ruleOrder,
      'ruleStatus': ?ruleStatus,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, AutomationRuleAction.fromMap),
      ),
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        AutomationRuleCriteria.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      isTerminal: pulumi.decodeOptionalInput(
        map['isTerminal'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      ruleOrder: pulumi.decodeInput(map['ruleOrder'], pulumi.decodeInt),
      ruleStatus: pulumi.decodeOptionalInput(
        map['ruleStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
