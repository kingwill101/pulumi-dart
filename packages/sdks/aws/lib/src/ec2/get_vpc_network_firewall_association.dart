// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetVpcNetworkFirewallAssociation {
  /// ARN of the firewall.
  final pulumi.Input<String> firewallArn;
  /// Mode of the firewall: `enforce` or `monitor`.
  final pulumi.Input<String> firewallMode;
  /// Status of the firewall for the VPC: `active`, `pending` or `disabling`.
  final pulumi.Input<String> firewallOnboardingStatus;

  /// Creates a new [GetVpcNetworkFirewallAssociation].
  /// [firewallArn] ARN of the firewall.
  /// [firewallMode] Mode of the firewall: `enforce` or `monitor`.
  /// [firewallOnboardingStatus] Status of the firewall for the VPC: `active`, `pending` or `disabling`.
  const GetVpcNetworkFirewallAssociation({
    required this.firewallArn,
    required this.firewallMode,
    required this.firewallOnboardingStatus,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallArn': firewallArn,
      'firewallMode': firewallMode,
      'firewallOnboardingStatus': firewallOnboardingStatus,
    };
  }

  factory GetVpcNetworkFirewallAssociation.fromMap(Map<String, dynamic> map) {
    return GetVpcNetworkFirewallAssociation(
      firewallArn: pulumi.Input.fromValue(map['firewallArn'] as String),
      firewallMode: pulumi.Input.fromValue(map['firewallMode'] as String),
      firewallOnboardingStatus: pulumi.Input.fromValue(map['firewallOnboardingStatus'] as String),
    );
  }
}
