// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_firewall_compute_beta_args_doc}
/// Arguments for getFirewall.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_firewall_compute_beta_args_doc}
class const GetFirewallComputeBetaArgs({
  required final pulumi.Input<String> firewall,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'firewall': firewall, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewall: pulumi.decodeInput(map['firewall'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
