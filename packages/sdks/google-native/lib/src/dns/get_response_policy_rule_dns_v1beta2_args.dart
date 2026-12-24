// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_v1beta2_get_response_policy_rule_dns_v1beta2_args_doc}
/// Arguments for getResponsePolicyRule.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_get_response_policy_rule_dns_v1beta2_args_doc}
class const GetResponsePolicyRuleDnsV1beta2Args({
  final pulumi.Input<String?>? clientOperationId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> responsePolicy,
  required final pulumi.Input<String> responsePolicyRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientOperationId': ?clientOperationId,
      'project': ?project,
      'responsePolicy': responsePolicy,
      'responsePolicyRule': responsePolicyRule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responsePolicy: pulumi.decodeInput(
        map['responsePolicy'],
        pulumi.decodeString,
      ),
      responsePolicyRule: pulumi.decodeInput(
        map['responsePolicyRule'],
        pulumi.decodeString,
      ),
    );
  }
}
