// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetFirewallIgwFirewallConfiguration {
  /// How the internet gateway firewall enforces its rules. `POLICY_CONTROLLED` means the firewall policy that AWS Network Security Manager associates with the firewall sets the enforcement mode.
  final pulumi.Input<String> enforcementMode;

  /// Creates a new [GetFirewallIgwFirewallConfiguration].
  /// [enforcementMode] How the internet gateway firewall enforces its rules. `POLICY_CONTROLLED` means the firewall policy that AWS Network Security Manager associates with the firewall sets the enforcement mode.
  const GetFirewallIgwFirewallConfiguration({
    required this.enforcementMode,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcementMode': enforcementMode,
    };
  }

  factory GetFirewallIgwFirewallConfiguration.fromMap(Map<String, dynamic> map) {
    return GetFirewallIgwFirewallConfiguration(
      enforcementMode: pulumi.Input.fromValue(map['enforcementMode'] as String),
    );
  }
}
