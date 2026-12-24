// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_region_network_firewall_policy_iam_policy_compute_beta_args_doc}
/// Arguments for getRegionNetworkFirewallPolicyIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_region_network_firewall_policy_iam_policy_compute_beta_args_doc}
class const GetRegionNetworkFirewallPolicyIamPolicyComputeBetaArgs({
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
      'region': region,
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
