// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_rewrite_rule_action_set.dart';
import 'application_gateway_rewrite_rule_condition.dart';

/// Rewrite rule of an application gateway.
class const ApplicationGatewayRewriteRule({
  /// Set of actions to be done as part of the rewrite Rule.
  final pulumi.Input<ApplicationGatewayRewriteRuleActionSet?>? actionSet,

  /// Conditions based on which the action set execution will be evaluated.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleCondition>?>? conditions,

  /// Name of the rewrite rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Rule Sequence of the rewrite rule that determines the order of execution of a particular rule in a RewriteRuleSet.
  final pulumi.Input<int?>? ruleSequence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionSet':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayRewriteRuleActionSet,
            Map<String, dynamic>
          >(actionSet, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'ruleSequence': ?ruleSequence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionSet: pulumi.decodeOptionalObjectInput(
        map['actionSet'],
        ApplicationGatewayRewriteRuleActionSet.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleCondition.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ruleSequence: pulumi.decodeOptionalInput(
        map['ruleSequence'],
        pulumi.decodeInt,
      ),
    );
  }
}
