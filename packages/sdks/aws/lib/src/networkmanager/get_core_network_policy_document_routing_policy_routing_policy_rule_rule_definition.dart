// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_routing_policy_routing_policy_rule_rule_definition_action.dart';
import 'get_core_network_policy_document_routing_policy_routing_policy_rule_rule_definition_match_condition.dart';

class const GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinition({
  /// Block defining the action to take when conditions match. Detailed below.
  required final pulumi.Input<
    GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionAction
  >
  action,

  /// Logic to apply when multiple match conditions are present. Valid values: `and`, `or`.
  final pulumi.Input<String?>? conditionLogic,

  /// List of conditions to match against routes. Detailed below.
  final pulumi.Input<
    List<
      GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionMatchCondition
    >?
  >?
  matchConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'conditionLogic': ?conditionLogic,
      'matchConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionMatchCondition
            >,
            List<Map<String, dynamic>>
          >(
            matchConditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionMatchCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionAction
            .fromMap,
      ),
      conditionLogic: pulumi.decodeOptionalInput(
        map['conditionLogic'],
        pulumi.decodeString,
      ),
      matchConditions: pulumi.decodeOptionalInput(
        map['matchConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinitionMatchCondition
              .fromMap,
        ),
      ),
    );
  }
}
