// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_get_web_region_forwarding_rule_service_iam_policy_get_web_region_forwarding_rule_service_iam_policy_args_doc}
/// Arguments for getWebRegionForwardingRuleServiceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_iap_get_web_region_forwarding_rule_service_iam_policy_get_web_region_forwarding_rule_service_iam_policy_args_doc}
class const GetWebRegionForwardingRuleServiceIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> forwardingRuleRegionServiceName,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Used to find the parent resource to bind the IAM policy to. If not specified,
  /// the value will be parsed from the identifier of the parent resource. If no region is provided in the parent identifier and no
  /// region is specified, it is taken from the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardingRuleRegionServiceName': forwardingRuleRegionServiceName,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardingRuleRegionServiceName: pulumi.decodeInput(
        map['forwardingRuleRegionServiceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
