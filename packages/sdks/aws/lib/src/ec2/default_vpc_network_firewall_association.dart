// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefaultVpcNetworkFirewallAssociation({
  final pulumi.Input<String?>? firewallArn,
  final pulumi.Input<String?>? firewallMode,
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
