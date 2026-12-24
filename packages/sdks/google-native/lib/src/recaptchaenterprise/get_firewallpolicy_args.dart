// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recaptchaenterprise_v1_get_firewallpolicy_args_doc}
/// Arguments for getFirewallpolicy.
/// {@endtemplate}
/// {@macro pulumi_recaptchaenterprise_v1_get_firewallpolicy_args_doc}
class const GetFirewallpolicyArgs({
  required final pulumi.Input<String> firewallpolicyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallpolicyId': firewallpolicyId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallpolicyId: pulumi.decodeInput(
        map['firewallpolicyId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
