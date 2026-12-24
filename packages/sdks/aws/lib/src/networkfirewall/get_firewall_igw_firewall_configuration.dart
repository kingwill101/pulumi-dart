// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallIgwFirewallConfiguration({
  /// How the internet gateway firewall enforces its rules. `POLICY_CONTROLLED` means the firewall policy that AWS Network Security Manager associates with the firewall sets the enforcement mode.
  required final pulumi.Input<String> enforcementMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enforcementMode': enforcementMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcementMode: pulumi.decodeInput(
        map['enforcementMode'],
        pulumi.decodeString,
      ),
    );
  }
}
