// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcNetworkFirewallAssociation({
  /// ARN of the firewall.
  final pulumi.Input<String?>? firewallArn,

  /// Mode of the firewall. `enforce` applies the firewall policy to traffic. `monitor` logs traffic that the policy would act on but doesn't block it.
  final pulumi.Input<String?>? firewallMode,

  /// Status of the firewall for the VPC. `active` means the firewall inspects traffic for the VPC, `pending` means AWS is still setting it up, and `disabling` means AWS is removing it.
  final pulumi.Input<String?>? firewallOnboardingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallArn': ?firewallArn,
      'firewallMode': ?firewallMode,
      'firewallOnboardingStatus': ?firewallOnboardingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallArn: pulumi.decodeOptionalInput(
        map['firewallArn'],
        pulumi.decodeString,
      ),
      firewallMode: pulumi.decodeOptionalInput(
        map['firewallMode'],
        pulumi.decodeString,
      ),
      firewallOnboardingStatus: pulumi.decodeOptionalInput(
        map['firewallOnboardingStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
