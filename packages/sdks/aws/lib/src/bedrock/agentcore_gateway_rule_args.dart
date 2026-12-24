// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_action.dart';
import 'agentcore_gateway_rule_condition.dart';
import 'agentcore_gateway_rule_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_gateway_rule_agentcore_gateway_rule_args_doc}
/// The set of arguments for AgentcoreGatewayRule.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_gateway_rule_agentcore_gateway_rule_args_doc}
class const AgentcoreGatewayRuleArgs({
  /// One or two `action` blocks defining what happens when the rule's conditions match. See Action below.
  final pulumi.Input<List<AgentcoreGatewayRuleAction>?>? actions,

  /// Up to two `condition` blocks that must all be satisfied for the rule's actions to apply. See Condition below.
  final pulumi.Input<List<AgentcoreGatewayRuleCondition>?>? conditions,

  /// Description of the rule. Between 1 and 256 characters.
  final pulumi.Input<String?>? description,

  /// Identifier of the gateway to attach the rule to.
  required final pulumi.Input<String> gatewayIdentifier,

  /// Priority of the rule, between 1 and 1000000. Rules are evaluated in ascending order of priority.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<AgentcoreGatewayRuleTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreGatewayRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreGatewayRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'gatewayIdentifier': gatewayIdentifier,
      'priority': priority,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayRuleTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreGatewayRuleAction.fromMap),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayRuleCondition.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gatewayIdentifier: pulumi.decodeInput(
        map['gatewayIdentifier'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreGatewayRuleTimeouts.fromMap,
      ),
    );
  }
}
