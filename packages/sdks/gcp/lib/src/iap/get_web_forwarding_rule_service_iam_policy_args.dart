// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_get_web_forwarding_rule_service_iam_policy_get_web_forwarding_rule_service_iam_policy_args_doc}
/// Arguments for getWebForwardingRuleServiceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iap_get_web_forwarding_rule_service_iam_policy_get_web_forwarding_rule_service_iam_policy_args_doc}
class const GetWebForwardingRuleServiceIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> forwardingRuleServiceName,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardingRuleServiceName': forwardingRuleServiceName,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardingRuleServiceName: pulumi.decodeInput(
        map['forwardingRuleServiceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
