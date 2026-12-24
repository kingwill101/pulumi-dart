// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_nat_rule_action_response_compute_beta.dart';

class const RouterNatRuleResponseComputeBeta({
  /// The action to be enforced for traffic that matches this rule.
  required final pulumi.Input<RouterNatRuleActionResponseComputeBeta> action,

  /// An optional description of this rule.
  required final pulumi.Input<String> description,

  /// CEL expression that specifies the match condition that egress traffic from a VM is evaluated against. If it evaluates to true, the corresponding `action` is enforced. The following examples are valid match expressions for public NAT: "inIpRange(destination.ip, '1.1.0.0/16') || inIpRange(destination.ip, '2.2.0.0/16')" "destination.ip == '1.1.0.1' || destination.ip == '8.8.8.8'" The following example is a valid match expression for private NAT: "nexthop.hub == '//networkconnectivity.googleapis.com/projects/my-project/locations/global/hubs/hub-1'"
  required final pulumi.Input<String> match,

  /// An integer uniquely identifying a rule in the list. The rule number must be a positive value between 0 and 65000, and must be unique among rules within a NAT.
  required final pulumi.Input<int> ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            RouterNatRuleActionResponseComputeBeta,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'description': description,
      'match': match,
      'ruleNumber': ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        RouterNatRuleActionResponseComputeBeta.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
    );
  }
}
