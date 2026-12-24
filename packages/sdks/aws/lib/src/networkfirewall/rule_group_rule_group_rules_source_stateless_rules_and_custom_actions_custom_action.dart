// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rules_source_stateless_rules_and_custom_actions_custom_action_action_definition.dart';

class const RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomAction({
  /// Configuration block describing the custom action associated with the `actionName`. See `actionDefinition` below for details.
  required final pulumi.Input<
    RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinition
  >
  actionDefinition,

  /// Friendly name of the custom action.
  required final pulumi.Input<String> actionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDefinition':
          pulumi.Input.mapInputValue<
            RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinition,
            Map<String, dynamic>
          >(actionDefinition, (value) => value.toMap()),
      'actionName': actionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDefinition: pulumi.decodeObjectInput(
        map['actionDefinition'],
        RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinition
            .fromMap,
      ),
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
    );
  }
}
