// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class VpcNetworkFirewallAssociation {
  /// ARN of the firewall.
  final pulumi.Input<String?>? firewallArn;
  /// Mode of the firewall. `enforce` applies the firewall policy to traffic. `monitor` logs traffic that the policy would act on but doesn't block it.
  final pulumi.Input<String?>? firewallMode;
  /// Status of the firewall for the VPC. `active` means the firewall inspects traffic for the VPC, `pending` means AWS is still setting it up, and `disabling` means AWS is removing it.
  final pulumi.Input<String?>? firewallOnboardingStatus;

  /// Creates a new [VpcNetworkFirewallAssociation].
  /// [firewallArn] ARN of the firewall.
  /// [firewallMode] Mode of the firewall. `enforce` applies the firewall policy to traffic. `monitor` logs traffic that the policy would act on but doesn't block it.
  /// [firewallOnboardingStatus] Status of the firewall for the VPC. `active` means the firewall inspects traffic for the VPC, `pending` means AWS is still setting it up, and `disabling` means AWS is removing it.
  const VpcNetworkFirewallAssociation({
    this.firewallArn,
    this.firewallMode,
    this.firewallOnboardingStatus,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallArn': ?firewallArn,
      'firewallMode': ?firewallMode,
      'firewallOnboardingStatus': ?firewallOnboardingStatus,
    };
  }

  factory VpcNetworkFirewallAssociation.fromMap(Map<String, dynamic> map) {
    return VpcNetworkFirewallAssociation(
      firewallArn: (() { final guardedValue = map['firewallArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      firewallMode: (() { final guardedValue = map['firewallMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      firewallOnboardingStatus: (() { final guardedValue = map['firewallOnboardingStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
