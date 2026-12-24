// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_firewall_policy_iam_policy_compute_beta_args_doc}
/// Arguments for getFirewallPolicyIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_firewall_policy_iam_policy_compute_beta_args_doc}
class const GetFirewallPolicyIamPolicyComputeBetaArgs({
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
