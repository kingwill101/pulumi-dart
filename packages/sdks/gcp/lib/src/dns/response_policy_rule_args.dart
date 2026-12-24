// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_rule_local_data.dart';

/// {@template pulumi_dns_response_policy_rule_response_policy_rule_args_doc}
/// The set of arguments for ResponsePolicyRule.
/// {@endtemplate}
/// {@macro pulumi_dns_response_policy_rule_response_policy_rule_args_doc}
class const ResponsePolicyRuleArgs({
  /// (Optional, Beta)
  /// Answer this query with a behavior rather than DNS data. Acceptable values are 'behaviorUnspecified', and 'bypassResponsePolicy'
  final pulumi.Input<String?>? behavior,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The DNS name (wildcard or exact) to apply this rule to. Must be unique within the Response Policy Rule.
  required final pulumi.Input<String> dnsName,

  /// Answer this query directly with DNS data. These ResourceRecordSets override any other DNS behavior for the matched name;
  /// in particular they override private zones, the public internet, and GCP internal DNS. No SOA nor NS types are allowed.
  /// Structure is documented below.
  final pulumi.Input<ResponsePolicyRuleLocalData?>? localData,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Identifies the response policy addressed by this request.
  required final pulumi.Input<String> responsePolicy,

  /// An identifier for this rule. Must be unique with the ResponsePolicy.
  required final pulumi.Input<String> ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': ?behavior,
      'deletionPolicy': ?deletionPolicy,
      'dnsName': dnsName,
      'localData':
          ?pulumi.Input.mapOptionalInputValue<
            ResponsePolicyRuleLocalData,
            Map<String, dynamic>
          >(localData, (value) => value.toMap()),
      'project': ?project,
      'responsePolicy': responsePolicy,
      'ruleName': ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeOptionalInput(
        map['behavior'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      localData: pulumi.decodeOptionalObjectInput(
        map['localData'],
        ResponsePolicyRuleLocalData.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responsePolicy: pulumi.decodeInput(
        map['responsePolicy'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
    );
  }
}
