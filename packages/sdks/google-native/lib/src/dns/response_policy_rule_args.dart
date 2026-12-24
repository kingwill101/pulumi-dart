// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_rule_behavior_dns_v1beta2.dart';
import 'response_policy_rule_local_data_dns_v1beta2.dart';

/// {@template pulumi_dns_v1beta2_response_policy_rule_args_doc}
/// The set of arguments for ResponsePolicyRule.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_response_policy_rule_args_doc}
class const ResponsePolicyRuleArgs({
  /// Answer this query with a behavior rather than DNS data.
  final pulumi.Input<ResponsePolicyRuleBehaviorDnsV1beta2?>? behavior,

  /// For mutating operation requests only. An optional identifier specified by the client. Must be unique for operation resources in the Operations collection.
  final pulumi.Input<String?>? clientOperationId,

  /// The DNS name (wildcard or exact) to apply this rule to. Must be unique within the Response Policy Rule.
  final pulumi.Input<String?>? dnsName,
  final pulumi.Input<String?>? kind,

  /// Answer this query directly with DNS data. These ResourceRecordSets override any other DNS behavior for the matched name; in particular they override private zones, the public internet, and GCP internal DNS. No SOA nor NS types are allowed.
  final pulumi.Input<ResponsePolicyRuleLocalDataDnsV1beta2?>? localData,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> responsePolicy,

  /// An identifier for this rule. Must be unique with the ResponsePolicy.
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior':
          ?pulumi.Input.mapOptionalInputValue<
            ResponsePolicyRuleBehaviorDnsV1beta2,
            String
          >(behavior, (value) => value.wireValue),
      'clientOperationId': ?clientOperationId,
      'dnsName': ?dnsName,
      'kind': ?kind,
      'localData':
          ?pulumi.Input.mapOptionalInputValue<
            ResponsePolicyRuleLocalDataDnsV1beta2,
            Map<String, dynamic>
          >(localData, (value) => value.toMap()),
      'project': ?project,
      'responsePolicy': responsePolicy,
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeEnumOptionalInput(
        map['behavior'],
        ResponsePolicyRuleBehaviorDnsV1beta2.fromValue,
      ),
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      localData: pulumi.decodeOptionalObjectInput(
        map['localData'],
        ResponsePolicyRuleLocalDataDnsV1beta2.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responsePolicy: pulumi.decodeInput(
        map['responsePolicy'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
