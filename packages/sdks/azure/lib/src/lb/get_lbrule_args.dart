// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lb_get_lbrule_get_lbrule_args_doc}
/// Arguments for getLBRule.
/// {@endtemplate}
/// {@macro pulumi_lb_get_lbrule_get_lbrule_args_doc}
class const GetLBRuleArgs({
  /// The ID of the Load Balancer Rule.
  required final pulumi.Input<String> loadbalancerId,

  /// The name of this Load Balancer Rule.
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
