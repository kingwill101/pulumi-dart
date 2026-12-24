// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcNetworkFirewallAssociation({
  /// ARN of the firewall.
  required final pulumi.Input<String> firewallArn,

  /// Mode of the firewall: `enforce` or `monitor`.
  required final pulumi.Input<String> firewallMode,

  /// Status of the firewall for the VPC: `active`, `pending` or `disabling`.
  required final pulumi.Input<String> firewallOnboardingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallArn': firewallArn,
      'firewallMode': firewallMode,
      'firewallOnboardingStatus': firewallOnboardingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallArn: pulumi.decodeInput(map['firewallArn'], pulumi.decodeString),
      firewallMode: pulumi.decodeInput(
        map['firewallMode'],
        pulumi.decodeString,
      ),
      firewallOnboardingStatus: pulumi.decodeInput(
        map['firewallOnboardingStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
