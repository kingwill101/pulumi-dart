// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appengine_v1beta_get_ingress_rule_appengine_v1beta_args_doc}
/// Arguments for getIngressRule.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1beta_get_ingress_rule_appengine_v1beta_args_doc}
class const GetIngressRuleAppengineV1betaArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> ingressRuleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appId': appId, 'ingressRuleId': ingressRuleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      ingressRuleId: pulumi.decodeInput(
        map['ingressRuleId'],
        pulumi.decodeString,
      ),
    );
  }
}
