// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_rule_local_data_response.dart';

/// Result data returned by getResponsePolicyRule.
class const GetResponsePolicyRuleResult({
  /// Answer this query with a behavior rather than DNS data.
  final String? behavior,

  /// The DNS name (wildcard or exact) to apply this rule to. Must be unique within the Response Policy Rule.
  final String? dnsName,
  final String? kind,

  /// Answer this query directly with DNS data. These ResourceRecordSets override any other DNS behavior for the matched name; in particular they override private zones, the public internet, and GCP internal DNS. No SOA nor NS types are allowed.
  final ResponsePolicyRuleLocalDataResponse? localData,

  /// An identifier for this rule. Must be unique with the ResponsePolicy.
  final String? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': ?behavior,
      'dnsName': ?dnsName,
      'kind': ?kind,
      'localData': ?localData?.toMap(),
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeOptional(map['behavior'], pulumi.decodeString),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      localData: pulumi.decodeNullableObject(
        map['localData'],
        ResponsePolicyRuleLocalDataResponse.fromMap,
      ),
      ruleName: pulumi.decodeOptional(map['ruleName'], pulumi.decodeString),
    );
  }
}
