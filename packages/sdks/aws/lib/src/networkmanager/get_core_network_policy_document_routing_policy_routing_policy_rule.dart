// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_routing_policy_routing_policy_rule_rule_definition.dart';

class const GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRule({
  /// Match conditions and actions for the rule. Detailed below.
  required final pulumi.Input<
    GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinition
  >
  ruleDefinition,

  /// Priority number for the rule within the routing policy. Must be between 1 and 9999. Lower numbers are evaluated first.
  required final pulumi.Input<int> ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleDefinition':
          pulumi.Input.mapInputValue<
            GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinition,
            Map<String, dynamic>
          >(ruleDefinition, (value) => value.toMap()),
      'ruleNumber': ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleDefinition: pulumi.decodeObjectInput(
        map['ruleDefinition'],
        GetCoreNetworkPolicyDocumentRoutingPolicyRoutingPolicyRuleRuleDefinition
            .fromMap,
      ),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
    );
  }
}
