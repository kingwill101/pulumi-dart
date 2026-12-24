// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_alpha_get_firewall_policy_args_doc}
/// Arguments for getFirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_get_firewall_policy_args_doc}
class const GetFirewallPolicyArgs({
  required final pulumi.Input<String> firewallPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'firewallPolicy': firewallPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallPolicy: pulumi.decodeInput(
        map['firewallPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
