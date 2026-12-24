// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_rewrite_rule_action_set_response.dart';
import 'application_gateway_rewrite_rule_condition_response.dart';

/// Rewrite rule of an application gateway.
class const ApplicationGatewayRewriteRuleResponse({
  /// Set of actions to be done as part of the rewrite Rule.
  final pulumi.Input<ApplicationGatewayRewriteRuleActionSetResponse?>?
  actionSet,

  /// Conditions based on which the action set execution will be evaluated.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleConditionResponse>?>?
  conditions,

  /// Name of the rewrite rule that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Rule Sequence of the rewrite rule that determines the order of execution of a particular rule in a RewriteRuleSet.
  final pulumi.Input<int?>? ruleSequence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionSet':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayRewriteRuleActionSetResponse,
            Map<String, dynamic>
          >(actionSet, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleConditionResponse,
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
        ApplicationGatewayRewriteRuleActionSetResponse.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleConditionResponse.fromMap,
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
