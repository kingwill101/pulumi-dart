// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_v2_action.dart';
import 'automation_rule_v2_criteria.dart';

/// {@template pulumi_securityhub_automation_rule_v2_automation_rule_v2_args_doc}
/// The set of arguments for AutomationRuleV2.
/// {@endtemplate}
/// {@macro pulumi_securityhub_automation_rule_v2_automation_rule_v2_args_doc}
class const AutomationRuleV2Args({
  /// Actions to take when the rule matches. Maximum of 1 action block. See `action` below.
  required final pulumi.Input<AutomationRuleV2Action> action,

  /// Filtering type and configuration of the automation rule. See `criteria` below.
  required final pulumi.Input<AutomationRuleV2Criteria> criteria,

  /// A description of the automation rule.
  required final pulumi.Input<String> description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the automation rule.
  required final pulumi.Input<String> ruleName,

  /// The priority of the rule. Lower values indicate higher priority.
  required final pulumi.Input<double> ruleOrder,

  /// The status of the rule. Valid values: `ENABLED`, `DISABLED`. Defaults to `ENABLED`.
  final pulumi.Input<String?>? ruleStatus,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            AutomationRuleV2Action,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'criteria':
          pulumi.Input.mapInputValue<
            AutomationRuleV2Criteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': description,
      'region': ?region,
      'ruleName': ruleName,
      'ruleOrder': ruleOrder,
      'ruleStatus': ?ruleStatus,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        AutomationRuleV2Action.fromMap,
      ),
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        AutomationRuleV2Criteria.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      ruleOrder: pulumi.decodeInput(map['ruleOrder'], pulumi.decodeNumber),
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
