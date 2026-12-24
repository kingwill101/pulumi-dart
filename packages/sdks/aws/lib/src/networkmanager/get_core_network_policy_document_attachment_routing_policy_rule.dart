// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_attachment_routing_policy_rule_action.dart';
import 'get_core_network_policy_document_attachment_routing_policy_rule_condition.dart';

class const GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule({
  /// Block defining the action to take when conditions match. Detailed below.
  required final pulumi.Input<
    GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleAction
  >
  action,

  /// Block argument. Detailed below.
  required final pulumi.Input<
    List<GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleCondition>
  >
  conditions,

  /// User-defined description that further helps identify the rule.
  final pulumi.Input<String?>? description,

  /// Set of AWS Region codes where this rule applies.
  final pulumi.Input<List<String>?>? edgeLocations,

  /// Integer from `1` to `65535` indicating the rule's order number. Rules are processed in order from the lowest numbered rule to the highest. Rules stop processing when a rule is matched.
  required final pulumi.Input<int> ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'conditions':
          pulumi.Input.mapInputValue<
            List<
              GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleCondition
            >,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'edgeLocations': ?edgeLocations,
      'ruleNumber': ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleAction.fromMap,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRuleCondition
              .fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      edgeLocations: pulumi.decodeOptionalInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
    );
  }
}
