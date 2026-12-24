// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lb_get_lboutbound_rule_get_lboutbound_rule_args_doc}
/// Arguments for getLBOutboundRule.
/// {@endtemplate}
/// {@macro pulumi_lb_get_lboutbound_rule_get_lboutbound_rule_args_doc}
class const GetLBOutboundRuleArgs({
  /// The ID of the Load Balancer in which the Outbound Rule exists.
  required final pulumi.Input<String> loadbalancerId,

  /// The name of this Load Balancer Outbound Rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loadbalancerId': loadbalancerId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadbalancerId: pulumi.decodeInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
