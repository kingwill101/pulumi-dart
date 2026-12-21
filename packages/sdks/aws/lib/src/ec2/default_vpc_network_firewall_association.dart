// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DefaultVpcNetworkFirewallAssociation {
  final pulumi.Input<String?>? firewallArn;
  final pulumi.Input<String?>? firewallMode;
  final pulumi.Input<String?>? firewallOnboardingStatus;

  /// Creates a new [DefaultVpcNetworkFirewallAssociation].
  /// [firewallArn] Optional.
  /// [firewallMode] Optional.
  /// [firewallOnboardingStatus] Optional.
  const DefaultVpcNetworkFirewallAssociation({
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

  factory DefaultVpcNetworkFirewallAssociation.fromMap(Map<String, dynamic> map) {
    return DefaultVpcNetworkFirewallAssociation(
      firewallArn: (() { final guardedValue = map['firewallArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      firewallMode: (() { final guardedValue = map['firewallMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      firewallOnboardingStatus: (() { final guardedValue = map['firewallOnboardingStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
