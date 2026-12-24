// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_action.dart';
import 'automation_rule_criteria.dart';

/// Input properties used for looking up and filtering AutomationRule resources.
class const AutomationRuleState({
  /// A block that specifies one or more actions to update finding fields if a finding matches the conditions specified in `Criteria`. Documented below.
  final pulumi.Input<List<AutomationRuleAction>?>? actions,

  /// The ARN of the Security Hub automation rule.
  final pulumi.Input<String?>? arn,

  /// A block that specifies a set of ASFF finding field attributes and corresponding expected values that Security Hub uses to filter findings. Documented below.
  final pulumi.Input<AutomationRuleCriteria?>? criteria,

  /// The description of the rule.
  final pulumi.Input<String?>? description,

  /// Specifies whether a rule is the last to be applied with respect to a finding that matches the rule criteria. Defaults to `false`.
  final pulumi.Input<bool?>? isTerminal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the rule.
  final pulumi.Input<String?>? ruleName,

  /// An integer ranging from 1 to 1000 that represents the order in which the rule action is applied to findings. Security Hub applies rules with lower values for this parameter first.
  final pulumi.Input<int?>? ruleOrder,

  /// Whether the rule is active after it is created.
  final pulumi.Input<String?>? ruleStatus,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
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
      'arn': ?arn,
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': ?description,
      'isTerminal': ?isTerminal,
      'region': ?region,
      'ruleName': ?ruleName,
      'ruleOrder': ?ruleOrder,
      'ruleStatus': ?ruleStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, AutomationRuleAction.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      criteria: pulumi.decodeOptionalObjectInput(
        map['criteria'],
        AutomationRuleCriteria.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isTerminal: pulumi.decodeOptionalInput(
        map['isTerminal'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      ruleOrder: pulumi.decodeOptionalInput(map['ruleOrder'], pulumi.decodeInt),
      ruleStatus: pulumi.decodeOptionalInput(
        map['ruleStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
